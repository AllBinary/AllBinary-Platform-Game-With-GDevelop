# Generated Code Do Not Modify

# Resolve operands against the selected instance and the generated scene and game globals. 
package org::allbinary::game::canvas::GDInstructionOperands;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

our $RANKS_PER_SUIT = 13;
our $SUITS = 4;
our $GRID_NEIGHBORS = "__Minesweeper.Neighbors";
our $NO_FILTERS = [(0) x (0)];

sub _init_fields {
    my ($self) = @_;
    $self->{scene} = undef unless exists $self->{scene};
    $self->{game} = undef unless exists $self->{game};
    $self->{state} = undef unless exists $self->{state};
    $self->{variables} = undef unless exists $self->{variables};
    $self->{util} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))->getInstance();
    $self->{arguments} = 'java::util::HashMap'->new();
    $self->{selection} = 'java::util::ArrayList'->new();
    $self->{other} = 'java::util::ArrayList'->new();
    $self->{context} = [(undef) x (0)];
    $self->{selected} = 0 unless exists $self->{selected};
    $self->{nearestNode} = -1;
    $self->{instanceFilters} = $org::allbinary::game::canvas::GDInstructionOperands::NO_FILTERS;
    $self->{pointerSource} = 0 unless exists $self->{pointerSource};
    $self->{pointerSelection} = "";
    $self->{countLayers} = 'java::util::ArrayList'->new();
    $self->{positionFilters} = 'java::util::ArrayList'->new();
    $self->{pointOffsetX} = 0 unless exists $self->{pointOffsetX};
    $self->{pointOffsetY} = 0 unless exists $self->{pointOffsetY};
}


sub cardColor {
    my ($class, $id) = @_;
        return ($id <= 2 * $org::allbinary::game::canvas::GDInstructionOperands::RANKS_PER_SUIT - 1 ? "Red" : "Black");
}


# throws Exception
sub cardId {
    my ($self, $layer, $behavior) = @_;
        my $path = "__behavior." . ($behavior // 'null') . ".CardId";
        if (!($self->{variables}->has($layer->{gdObject}, $path))) {
            return 0.0;
        }
        return $self->numericVariable($layer->{gdObject}, $path);
}


# throws Exception
sub setCardId {
    my ($self, $layer, $behavior, $id) = @_;
        $self->{variables}->set($layer->{gdObject}, "__behavior." . ($behavior // 'null') . ".CardId", $id);
}


sub cardNumber {
    my ($class, $id, $member) = @_;
        if (("Value" eq ($member // "\x{110000}"))) {
            return $id % $org::allbinary::game::canvas::GDInstructionOperands::RANKS_PER_SUIT;
        }
        if (("SuiteId" eq ($member // "\x{110000}"))) {
            return POSIX::floor($id / $org::allbinary::game::canvas::GDInstructionOperands::RANKS_PER_SUIT);
        }
        if (("Id" eq ($member // "\x{110000}"))) {
            return $id;
        }
        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unknown card property " . ($member // 'null'));
}


# throws Exception
sub checkCard {
    my ($self, $layer, $type, $behavior, $expression) = @_;
        my $id = $self->cardId($layer, $behavior);
        if ((substr($type, -length("::CheckColor")) eq "::CheckColor")) {
            return ('org::allbinary::game::canvas::GDInstructionOperands'->cardColor($id) eq ($self->text($expression) // "\x{110000}"));
        }
        return 'org::allbinary::game::canvas::GDInstructionOperands'->cardNumber($id, do { my $js = $type; my $jsb = rindex($type, "::Check") + 7; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) }) == $self->number($expression);
}


sub sourceLayer {
    my ($self, $candidates) = @_;
        if ($self->{pointerSource}) {
            for my $candidate (@{java::lang::Object::jforeach($candidates)}) {
                if ($self->{state}->overPointer($candidate, $self->{util}->MouseX(), $self->{util}->MouseY())) {
                    return $candidate;
                }
            }
        }
        if ($self->{nearestNode} >= 0 && $self->{state}->{nearestByNode}->containsKey($self->{nearestNode})) {
            my $nearest = $self->{state}->{nearestByNode}->get($self->{nearestNode});
            if ($candidates->contains($nearest)) {
                return $nearest;
            }
        }
        if ((0 + $self->{selected}) < $self->{selection}->size() && $candidates->contains($self->{selection}->get($self->{selected}))) {
            return $self->{selection}->get($self->{selected});
        }
        for my $candidate (@{java::lang::Object::jforeach($self->{context})}) {
            if (defined($candidate) && $candidates->contains($candidate)) {
                return $candidate;
            }
        }
        return $candidates->get(0);
}


sub addPositionFilter {
    my ($self, $target, $horizontal, $op, $threshold, $inverted) = @_;
        $self->{positionFilters}->add('org::allbinary::game::canvas::PositionFilter'->new($target, $horizontal, $op, $threshold, $inverted));
}


# throws Exception
sub pickedCount {
    my ($self, $target, $candidates) = @_;
        if ($self->{positionFilters}->isEmpty()) {
            return $candidates->size();
        }
        my $count = 0;
        for my $candidate (@{java::lang::Object::jforeach($candidates)}) {
            my $picked = 1;
            for my $filter (@{java::lang::Object::jforeach($self->{positionFilters})}) {
                if (($filter->{target} eq ($target // "\x{110000}"))) {
                    my $position = ($filter->{horizontal} ? $candidate->{gdObject}->X() : $candidate->{gdObject}->Y());
                    if (do { my $jc = $filter->{inverted}; $jc } == 'org::allbinary::game::canvas::GDInstructionOperands'->compare($position, do { my $jc = $filter->{op}; $jc }, $self->number($filter->{threshold}))) {
                        $picked = 0;
                        last;
                    }
                }
            }
            if ($picked) {
                (++$count > 2147483647 && ($count = -2147483648));
            }
        }
        return $count;
}


# throws Exception
sub countInstances {
    my ($self, $target, $picked) = @_;
        if ($picked) {
            $self->collect($target, $self->{countLayers});
        } else {
            $self->collectScene($target, $self->{countLayers});
        }
        return ($picked ? $self->pickedCount($target, $self->{countLayers}) : $self->{countLayers}->size());
}


sub new {
    my ($class, $scene, $game) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{scene} = $scene;
        $self->{game} = $game;
        $self->{state} = $scene->{instructions};
        $self->{variables} = $self->{state}->{variables};
    return $self;
}


# throws Exception
sub collect {
    my ($self, $name, $list) = @_;
        $self->collectScene($name, $list);
        if (!((length($self->{pointerSelection}) == 0)) && ($self->{pointerSelection} eq ($name // "\x{110000}"))) {
            for (my $n = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $n >= 0; $n--) {
                if (!($self->{state}->overPointer($list->get($n), $self->{util}->MouseX(), $self->{util}->MouseY()))) {
                    $list->remove($n);
                }
            }
        }
        for my $node (@{java::lang::Object::jforeach($self->{instanceFilters})}) {
            $self->{state}->picks($node)->restrict($list);
        }
}


# throws Exception
sub copyGridFields {
    my ($self, $source, $target, $fields) = @_;
        if (!defined($source) || !defined($target) || $source->isDestroyed() || $target->isDestroyed()) {
            return 0;
        }
        for my $field (@{java::lang::Object::jforeach($fields)}) {
            if (!(($source->{gdObject}->{name} eq ($field->[0] // "\x{110000}")))) {
                next;
            }
            my $path = $field->[1];
            my $value = ($self->{variables}->has($source->{gdObject}, $path) ? $self->{variables}->get($source->{gdObject}, $path) : $field->[2]);
            $self->{variables}->set($target->{gdObject}, $path, $value);
        }
        return 1;
}


# throws Exception
sub collectScene {
    my ($self, $name, $list) = @_;
        $list->clear();
        if ($self->{state}->{releasedGroups}->containsKey($name)) {
            my $picked = $self->{state}->{releasedGroups}->get($name);
            if (!($picked->isDestroyed())) {
                $list->add($picked);
            }
            return;
        }
        $self->{variables}->collect($self->{scene}, $name, $list);
        if ($list->isEmpty()) {
            $self->{variables}->collect($self->{game}, $name, $list);
        }
}


# throws Exception
sub owner {
    my ($self, $path) = @_;
        my $dot = index($path, ".");
        my $bracket = index($path, "[");
        my $end = ($bracket < 0 ? $dot : ($dot < 0 ? $bracket : List::Util::min($dot, $bracket)));
        my $root = ($end < 0 ? $path : (($end) <= length($path) && ($end) >= 0 ? substr($path, 0, ($end)) : java::lang::Object::jsubstring($path, 0, ($end))));
        if (!($self->{variables}->has($self->{scene}, $root)) && $self->{variables}->has($self->{game}, $root)) {
            return $self->{game};
        }
        return $self->{scene};
}


sub unquote {
    my ($class, $value) = @_;
        if (length($value) >= 2 && (index($value, "\"") == 0) && (substr($value, -length("\"")) eq "\"")) {
            my $literal = ((length($value) - 1) <= length($value) && 1 <= (length($value) - 1) ? substr($value, 1, (length($value) - 1) - 1) : java::lang::Object::jsubstring($value, 1, (length($value) - 1)));
            if (index($literal, "\\") < 0) {
                return $literal;
            }
            my $text = 'java::lang::StringBuilder'->new();
            for (my $i = 0; $i < length($literal); $i++) {
                my $ch = (($i) >= 0 && ($i) < length($literal) ? substr($literal, $i, 1) : java::lang::Object::jsioobe($i, $literal));
                if ($ch eq "\\" && (((($i + 1) & 4294967295) ^ 2147483648) - 2147483648) < length($literal)) {
                    my $escaped = do { my $js = $literal; my $ji = (++$i > 2147483647 ? ($i = -2147483648) : $i); $ji >= 0 && $ji < length($js) ? substr($js, $ji, 1) : java::lang::Object::jsioobe($ji, $js) };
                    if ($escaped ne "\\" && $escaped ne "\"") {
                        $text->append("\\");
                    }
                    $text->append($escaped);
                } else {
                    $text->append($ch);
                }
            }
            return java::lang::Object::jstring($text);
        }
        return $value;
}


sub compare {
    my ($class, $left, $op, $right) = @_;
        for my $switch_value ($op) {
            my $switch_start = 6;
                $switch_start = 0 if $switch_value eq "=";
                $switch_start = 0 if $switch_value eq "==";
                $switch_start = 1 if $switch_value eq "!=";
                $switch_start = 1 if $switch_value eq "<>";
                $switch_start = 2 if $switch_value eq "<";
                $switch_start = 3 if $switch_value eq "<=";
                $switch_start = 4 if $switch_value eq ">";
                $switch_start = 5 if $switch_value eq ">=";
            if ($switch_start <= 0) {
                return $left == $right;
            }
            if ($switch_start <= 1) {
                return $left != $right;
            }
            if ($switch_start <= 2) {
                return $left < $right;
            }
            if ($switch_start <= 3) {
                return $left <= $right;
            }
            if ($switch_start <= 4) {
                return $left > $right;
            }
            if ($switch_start <= 5) {
                return $left >= $right;
            }
            if ($switch_start <= 6) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Comparison " . ($op // 'null'));
            }
        }
}


sub expressionProperty {
    my ($self, $anyType, $name) = @_;
        return 'org::allbinary::game::canvas::GDInstructionOperands'->property($anyType, $name);
}


sub halfExtent {
    my ($class, $anyType, $horizontal) = @_;
        my $width = ($horizontal ? $anyType->{width} : $anyType->{height});
        my $height = ($horizontal ? $anyType->{height} : $anyType->{width});
        my $angle = do { use integer; $anyType->Angle() % 180 };
        if ($angle == 0) {
            return $width * 0.5;
        }
        if (((((abs($angle)) & 4294967295) ^ 2147483648) - 2147483648) == 90) {
            return $height * 0.5;
        }
        my $radians = (($angle) * 3.14159265358979 / 180);
        return (abs(cos($radians)) * $width + abs(sin($radians)) * $height) * 0.5;
}


sub edgeCoordinate {
    my ($class, $layer, $side) = @_;
        my $horizontal = ("BoundingBoxLeft" eq ($side // "\x{110000}")) || ("BoundingBoxRight" eq ($side // "\x{110000}"));
        return 'org::allbinary::game::canvas::GDInstructionOperands'->property($layer->{gdObject}, $side) - (($horizontal ? $layer->spriteOriginX() : $layer->spriteOriginY()));
}


sub movingCenter {
    my ($class, $layer, $horizontal) = @_;
        my $origin = ($horizontal ? $layer->spriteOriginX() : $layer->spriteOriginY());
        if ($origin == 0) {
            return 'org::allbinary::game::canvas::GDInstructionOperands'->property($layer->{gdObject}, ($horizontal ? "BoundingBoxCenterX" : "BoundingBoxCenterY"));
        }
        return (($horizontal ? $layer->{gdObject}->X() + $layer->{gdObject}->{width} * 0.5 : $layer->{gdObject}->Y() + $layer->{gdObject}->{height} * 0.5)) - $origin;
}


sub distanceToClosestEdge {
    my ($class, $center, $moving) = @_;
        my $x = 'org::allbinary::game::canvas::GDInstructionOperands'->movingCenter($moving, 1);
        my $y = 'org::allbinary::game::canvas::GDInstructionOperands'->movingCenter($moving, 0);
        my $left = 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($center, "BoundingBoxLeft");
        my $right = 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($center, "BoundingBoxRight");
        my $top = 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($center, "BoundingBoxTop");
        my $bottom = 'org::allbinary::game::canvas::GDInstructionOperands'->edgeCoordinate($center, "BoundingBoxBottom");
        if ($x >= $left && $x <= $right && $y >= $top && $y <= $bottom) {
            return java::lang::Object::jfmin(java::lang::Object::jfmin($x - $left, $right - $x), java::lang::Object::jfmin($y - $top, $bottom - $y));
        }
        return 'Math'->hypot($x - java::lang::Object::jfmax($left, java::lang::Object::jfmin($right, $x)), $y - java::lang::Object::jfmax($top, java::lang::Object::jfmin($bottom, $y)));
}


# throws Exception
sub rectangleObjects {
    my ($self, $name) = @_;
        if ((Scalar::Util::blessed($self->{arguments}->get($name)) && $self->{arguments}->get($name)->isa('org::allbinary::game::layer::GDGameLayer'))) {
            $self->{other}->clear();
            $self->{other}->add($self->{arguments}->get($name));
        } else {
            $self->collect($name, $self->{other});
        }
}


sub property {
    my ($class, $anyType, $name) = @_;
        for my $switch_value ($name) {
            my $switch_start = 23;
                $switch_start = 0 if $switch_value eq "Opacity";
                $switch_start = 1 if $switch_value eq "CurrentTime";
                $switch_start = 2 if $switch_value eq "Duration";
                $switch_start = 3 if $switch_value eq "Volume";
                $switch_start = 4 if $switch_value eq "PlaybackSpeed";
                $switch_start = 5 if $switch_value eq "Width";
                $switch_start = 6 if $switch_value eq "Height";
                $switch_start = 7 if $switch_value eq "X";
                $switch_start = 8 if $switch_value eq "Y";
                $switch_start = 9 if $switch_value eq "BoundingBoxLeft";
                $switch_start = 10 if $switch_value eq "BoundingBoxTop";
                $switch_start = 11 if $switch_value eq "CenterX";
                $switch_start = 11 if $switch_value eq "BoundingBoxCenterX";
                $switch_start = 12 if $switch_value eq "CenterY";
                $switch_start = 12 if $switch_value eq "BoundingBoxCenterY";
                $switch_start = 13 if $switch_value eq "BoundingBoxRight";
                $switch_start = 14 if $switch_value eq "BoundingBoxBottom";
                $switch_start = 15 if $switch_value eq "Animation";
                $switch_start = 16 if $switch_value eq "AnimationSpeedScale";
                $switch_start = 17 if $switch_value eq "SpineObject::Animation";
                $switch_start = 17 if $switch_value eq "SpineObject::SpineObject::Animation";
                $switch_start = 18 if $switch_value eq "ZOrder";
                $switch_start = 19 if $switch_value eq "Direction";
                $switch_start = 20 if $switch_value eq "ScaleX";
                $switch_start = 21 if $switch_value eq "ScaleY";
                $switch_start = 22 if $switch_value eq "Angle";
            if ($switch_start <= 0) {
                return $anyType->{opacity};
            }
            if ($switch_start <= 1) {
                return $anyType->{video}->time();
            }
            if ($switch_start <= 2) {
                return $anyType->{video}->duration();
            }
            if ($switch_start <= 3) {
                return $anyType->{video}->volume();
            }
            if ($switch_start <= 4) {
                return 1.0;
            }
            if ($switch_start <= 5) {
                return $anyType->{width};
            }
            if ($switch_start <= 6) {
                return $anyType->{height};
            }
            if ($switch_start <= 7) {
                return $anyType->X();
            }
            if ($switch_start <= 8) {
                return $anyType->Y();
            }
            if ($switch_start <= 9) {
                return $anyType->X() + $anyType->{width} * 0.5 - 'org::allbinary::game::canvas::GDInstructionOperands'->halfExtent($anyType, 1);
            }
            if ($switch_start <= 10) {
                return $anyType->Y() + $anyType->{height} * 0.5 - 'org::allbinary::game::canvas::GDInstructionOperands'->halfExtent($anyType, 0);
            }
            if ($switch_start <= 11) {
                return $anyType->X() + $anyType->{width} * (0.5 - $anyType->{maskAnchorX});
            }
            if ($switch_start <= 12) {
                return $anyType->Y() + $anyType->{height} * (0.5 - $anyType->{maskAnchorY});
            }
            if ($switch_start <= 13) {
                return $anyType->X() + $anyType->{width} * 0.5 + 'org::allbinary::game::canvas::GDInstructionOperands'->halfExtent($anyType, 1);
            }
            if ($switch_start <= 14) {
                return $anyType->Y() + $anyType->{height} * 0.5 + 'org::allbinary::game::canvas::GDInstructionOperands'->halfExtent($anyType, 0);
            }
            if ($switch_start <= 15) {
                return $anyType->{animation};
            }
            if ($switch_start <= 16) {
                return $anyType->{timeScale};
            }
            if ($switch_start <= 17) {
                return $anyType->{animationMixingDuration};
            }
            if ($switch_start <= 18) {
                return (((($anyType->{zOrder} - $anyType->{placementDepthBase}) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($switch_start <= 19) {
                return $anyType->directionOrAngle();
            }
            if ($switch_start <= 20) {
                return $anyType->{scaleX};
            }
            if ($switch_start <= 21) {
                return $anyType->{scaleY};
            }
            if ($switch_start <= 22) {
                return $anyType->Angle();
            }
            if ($switch_start <= 23) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Object property " . ($name // 'null'));
            }
        }
}


sub operator {
    my ($class, $expression, $operators) = @_;
        my $depth = 0;
        my $last = -1;
        my $quoted = 0;
        for (my $i = 0; $i < length($expression); $i++) {
            my $ch = (($i) >= 0 && ($i) < length($expression) ? substr($expression, $i, 1) : java::lang::Object::jsioobe($i, $expression));
            if ($quoted && $ch eq "\\") {
                (++$i > 2147483647 && ($i = -2147483648));
                next;
            }
            if ($ch eq "\"") {
                $quoted = !($quoted);
            }
            if ($quoted) {
                next;
            }
            if ($ch eq "(" || $ch eq "[") {
                (++$depth > 2147483647 && ($depth = -2147483648));
            }
            if ($ch eq ")" || $ch eq "]") {
                (--$depth < -2147483648 && ($depth = 2147483647));
            }
            if ($depth < 0) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unbalanced expression " . ($expression // 'null'));
            }
            if ($depth == 0 && index($operators, $ch) >= 0) {
                my $previous = (((($i - 1) & 4294967295) ^ 2147483648) - 2147483648);
                while ($previous >= 0 && ((($previous) >= 0 && ($previous) < length($expression) ? substr($expression, $previous, 1) : java::lang::Object::jsioobe($previous, $expression)) =~ /^\s$/)) {
                    (--$previous < -2147483648 && ($previous = 2147483647));
                }
                if ($previous < 0 || index("+-*/(", (($previous) >= 0 && ($previous) < length($expression) ? substr($expression, $previous, 1) : java::lang::Object::jsioobe($previous, $expression))) >= 0) {
                    next;
                }
                if ($previous > 0 && index("eE", (($previous) >= 0 && ($previous) < length($expression) ? substr($expression, $previous, 1) : java::lang::Object::jsioobe($previous, $expression))) >= 0 && ((($previous - 1) >= 0 && ($previous - 1) < length($expression) ? substr($expression, $previous - 1, 1) : java::lang::Object::jsioobe($previous - 1, $expression)) =~ /^\d$/) && ($ch eq "+" || $ch eq "-")) {
                    next;
                }
                $last = $i;
            }
        }
        if ($depth != 0 || $quoted) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unbalanced expression " . ($expression // 'null'));
        }
        return $last;
}


sub term {
    my ($class, $value) = @_;
        my $term = ($value =~ s/^\s+|\s+$//gr);
        if ((index($term, "this.gdUtil.") == 0)) {
            return ((length("this.gdUtil.")) >= 0 && (length("this.gdUtil.")) <= length($term) ? substr($term, (length("this.gdUtil."))) : java::lang::Object::jsubstring($term, (length("this.gdUtil."))));
        }
        if ((index($term, "gdUtil.") == 0)) {
            return ((length("gdUtil.")) >= 0 && (length("gdUtil.")) <= length($term) ? substr($term, (length("gdUtil."))) : java::lang::Object::jsubstring($term, (length("gdUtil."))));
        }
        return $term;
}


sub path {
    my ($class, $value) = @_;
        my $name = ($value =~ s/^\s+|\s+$//gr);
        if ((index($name, "this.globals.") == 0)) {
            return ((length("this.globals.")) >= 0 && (length("this.globals.")) <= length($name) ? substr($name, (length("this.globals."))) : java::lang::Object::jsubstring($name, (length("this.globals."))));
        }
        if ((index($name, "this.gameGlobals.") == 0)) {
            return ((length("this.gameGlobals.")) >= 0 && (length("this.gameGlobals.")) <= length($name) ? substr($name, (length("this.gameGlobals."))) : java::lang::Object::jsubstring($name, (length("this.gameGlobals."))));
        }
        if ((index($name, "globals.") == 0)) {
            return ((length("globals.")) >= 0 && (length("globals.")) <= length($name) ? substr($name, (length("globals."))) : java::lang::Object::jsubstring($name, (length("globals."))));
        }
        if ((index($name, "gameGlobals.") == 0)) {
            return ((length("gameGlobals.")) >= 0 && (length("gameGlobals.")) <= length($name) ? substr($name, (length("gameGlobals."))) : java::lang::Object::jsubstring($name, (length("gameGlobals."))));
        }
        if ((index($name, "this.") == 0)) {
            return ((length("this.")) >= 0 && (length("this.")) <= length($name) ? substr($name, (length("this."))) : java::lang::Object::jsubstring($name, (length("this."))));
        }
        return $name;
}


# throws Exception
sub scope {
    my ($self, $expression) = @_;
        if ((index($expression, "this.gameGlobals.") == 0) || (index($expression, "gameGlobals.") == 0)) {
            return $self->{game};
        }
        if ((index($expression, "this.") == 0) || (index($expression, "globals.") == 0)) {
            return $self->{scene};
        }
        return $self->owner($expression);
}


sub stringValue {
    my ($class, $value) = @_;
        if ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value))) {
            my $number = $value;
            if (($number // java::lang::Object::jnpe()) == int($number // java::lang::Object::jnpe())) {
                return ("" . (int($number // java::lang::Object::jnpe())));
            }
        }
        return ("" . (($value // 'null')));
}


# throws Exception
sub variableText {
    my ($self, $owner, $path) = @_;
        my $open = index($path, "[");
        if ($open > 0 && (substr($path, -length("]")) eq "]") && !((index($path, "][") >= 0))) {
            my $base = (($open) <= length($path) && ($open) >= 0 ? substr($path, 0, ($open)) : java::lang::Object::jsubstring($path, 0, ($open)));
            if ($self->{variables}->has($owner, $base)) {
                my $array = $self->{variables}->get($owner, $base);
                if (ref($array)->isArray()) {
                    my $index = java::lang::Object::jd2i($self->number((($open + 1) >= 0 && (length($path) - 1) <= length($path) && ($open + 1) <= (length($path) - 1) ? substr($path, ($open + 1), (length($path) - 1) - ($open + 1)) : java::lang::Object::jsubstring($path, ($open + 1), (length($path) - 1)))));
                    if ($index < 0 || $index >= 'java::lang::reflect::Array'->getLength($array)) {
                        return "";
                    }
                    return 'org::allbinary::game::canvas::GDInstructionOperands'->stringValue('java::lang::reflect::Array'->get($array, $index));
                }
            }
        }
        if (!($self->{variables}->has($owner, $path))) {
            return "";
        }
        return 'org::allbinary::game::canvas::GDInstructionOperands'->stringValue($self->{variables}->get($owner, $path));
}


sub channel {
    my ($class, $hue, $saturation, $lightness, $offset) = @_;
        my $k = java::lang::Object::jdrem(($offset + $hue / 30.0), 12.0);
        my $amplitude = $saturation * java::lang::Object::jfmin($lightness, 1.0 - $lightness);
        my $factor = java::lang::Object::jfmax(-1, java::lang::Object::jfmin(1, java::lang::Object::jfmin($k - 3.0, 9.0 - $k)));
        return int(java::lang::Object::jround_long(255.0 * ($lightness - $amplitude * $factor)));
}


# throws Exception
sub rgbMean {
    my ($self, $arguments) = @_;
        my $last = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arguments, ",");
        my $first = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($last) <= length($arguments) && ($last) >= 0 ? substr($arguments, 0, ($last)) : java::lang::Object::jsubstring($arguments, 0, ($last))), ",");
        my $low = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($self->text((($first) <= length($arguments) && ($first) >= 0 ? substr($arguments, 0, ($first)) : java::lang::Object::jsubstring($arguments, 0, ($first)))));
        my $high = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($self->text((($first + 1) >= 0 && ($last) <= length($arguments) && ($first + 1) <= ($last) ? substr($arguments, ($first + 1), ($last) - ($first + 1)) : java::lang::Object::jsubstring($arguments, ($first + 1), ($last)))));
        my $ratio = $self->number((($last + 1) >= 0 && ($last + 1) <= length($arguments) ? substr($arguments, ($last + 1)) : java::lang::Object::jsubstring($arguments, ($last + 1))));
        my $color = 'java::lang::StringBuilder'->new();
        for (my $shift = 16; $shift >= 0; $shift = (((($shift - (8)) & 4294967295) ^ 2147483648) - 2147483648)) {
            if ($shift < 16) {
                $color->append(";");
            }
            my $a = ((((((($low) & 4294967295) >> (($shift) & 31)) & 4294967295) ^ 2147483648) - 2147483648)) & 255;
            my $b = ((((((($high) & 4294967295) >> (($shift) & 31)) & 4294967295) ^ 2147483648) - 2147483648)) & 255;
            $color->append(List::Util::max(0, List::Util::min(255, int(java::lang::Object::jround_long($a + $ratio * ((((($b - $a) & 4294967295) ^ 2147483648) - 2147483648)))))));
        }
        return java::lang::Object::jstring($color);
}


# throws Exception
sub hslToRgb {
    my ($self, $arguments) = @_;
        my $last = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arguments, ",");
        if ($last <= 0) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Expected HSL components");
        }
        my $first = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($last) <= length($arguments) && ($last) >= 0 ? substr($arguments, 0, ($last)) : java::lang::Object::jsubstring($arguments, 0, ($last))), ",");
        if ($first <= 0 || 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($first) <= length($arguments) && ($first) >= 0 ? substr($arguments, 0, ($first)) : java::lang::Object::jsubstring($arguments, 0, ($first))), ",") >= 0) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Expected three HSL components");
        }
        my $hue = java::lang::Object::jdrem((java::lang::Object::jdrem($self->number((($first) <= length($arguments) && ($first) >= 0 ? substr($arguments, 0, ($first)) : java::lang::Object::jsubstring($arguments, 0, ($first)))), 360.0) + 360.0), 360.0);
        my $saturation = java::lang::Object::jfmax(0, java::lang::Object::jfmin(100, $self->number((($first + 1) >= 0 && ($last) <= length($arguments) && ($first + 1) <= ($last) ? substr($arguments, ($first + 1), ($last) - ($first + 1)) : java::lang::Object::jsubstring($arguments, ($first + 1), ($last)))))) / 100.0;
        my $lightness = java::lang::Object::jfmax(0, java::lang::Object::jfmin(100, $self->number((($last + 1) >= 0 && ($last + 1) <= length($arguments) ? substr($arguments, ($last + 1)) : java::lang::Object::jsubstring($arguments, ($last + 1)))))) / 100.0;
        return 'org::allbinary::game::canvas::GDInstructionOperands'->channel($hue, $saturation, $lightness, 0) . ";" . 'org::allbinary::game::canvas::GDInstructionOperands'->channel($hue, $saturation, $lightness, 8) . ";" . 'org::allbinary::game::canvas::GDInstructionOperands'->channel($hue, $saturation, $lightness, 4);
}


# throws Exception
sub cameraLayer {
    my ($self, $arguments) = @_;
        my $comma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arguments, ",");
        return $self->text(($comma < 0 ? $arguments : (($comma) <= length($arguments) && ($comma) >= 0 ? substr($arguments, 0, ($comma)) : java::lang::Object::jsubstring($arguments, 0, ($comma)))));
}


# throws Exception
sub structurePath {
    my ($self, $raw) = @_;
        my $path = 'org::allbinary::game::canvas::GDInstructionOperands'->path($raw);
        my $result = 'java::lang::StringBuilder'->new();
        my $start = 0;
        my $open = index($path, "[");
        while ($open >= 0) {
            my $end = index($path, "]", $open);
            if ($end == -1) {
                return $path;
            }
            my $identifier = (($open + 1) >= 0 && ($end) <= length($path) && ($open + 1) <= ($end) ? substr($path, ($open + 1), ($end) - ($open + 1)) : java::lang::Object::jsubstring($path, ($open + 1), ($end)));
            my $base = (($open) <= length($path) && ($open) >= 0 ? substr($path, 0, ($open)) : java::lang::Object::jsubstring($path, 0, ($open)));
            my $arrayOwner = $self->owner($base);
            if ($start == 0 && $self->{variables}->has($arrayOwner, $base) && ref($self->{variables}->get($arrayOwner, $base))->isArray()) {
                $result->append($base)->append(".")->append(java::lang::Object::jd2i($self->number($identifier)));
            } elsif (index($identifier, ".") > 0 && !((index($identifier, "\"") == 0))) {
                $result->append($path, $start, $open)->append(".")->append($self->text($identifier));
            } elsif ($self->{arguments}->containsKey($identifier)) {
                $result->append($path, $start, $open)->append(".")->append($self->{arguments}->get($identifier));
            } elsif ((index($identifier, "\"") == 0) || (substr($identifier, -length(")")) eq ")")) {
                $result->append($path, $start, $open)->append(".")->append($self->text($identifier));
            } else {
                $result->append($path, $start, $open)->append(".")->append($identifier);
            }
            $start = (((($end + 1) & 4294967295) ^ 2147483648) - 2147483648);
            $open = index($path, "[", $start);
        }
        return java::lang::Object::jstring($result->append((($start) >= 0 && ($start) <= length($path) ? substr($path, ($start)) : java::lang::Object::jsubstring($path, ($start)))));
}


# throws Exception
sub objectText {
    my ($self, $name, $field) = @_;
        $self->collect($name, $self->{other});
        if ($self->{other}->isEmpty()) {
            return "";
        }
        my $owner = $self->sourceLayer($self->{other})->{gdObject};
        return ($self->{variables}->has($owner, $field) ? $self->variableText($owner, $field) : "");
}


# throws Exception
sub choose {
    my ($self, $argument) = @_;
        my $choices = [split(",", $self->text($argument), -1)];
        return $choices->[$self->{util}->Random_jsig_INT(((((scalar(@{$choices}) - 1) & 4294967295) ^ 2147483648) - 2147483648))];
}


sub parseChoice {
    my ($class, $raw) = @_;
        my $value = ($raw =~ s/^\s+|\s+$//gr);
        my $index = ((index($value, "+") == 0) || (index($value, "-") == 0) ? 1 : 0);
        my $start = $index;
        while ($index < length($value) && (($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) ge "0" && (($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) le "9") {
            (++$index > 2147483647 && ($index = -2147483648));
        }
        my $digits = (((($index - $start) & 4294967295) ^ 2147483648) - 2147483648);
        if ($index < length($value) && (($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) eq ".") {
            (++$index > 2147483647 && ($index = -2147483648));
            while ($index < length($value) && (($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) ge "0" && (($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) le "9") {
                (++$index > 2147483647 && ($index = -2147483648));
                (++$digits > 2147483647 && ($digits = -2147483648));
            }
        }
        if ($digits == 0) {
            return (9**9**9 - 9**9**9);
        }
        if ($index < length($value) && ((($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) eq "E" || (($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) eq "e")) {
            my $exp = ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648)));
            if ($index < length($value) && ((($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) eq "-" || (($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) eq "+")) {
                (++$index > 2147483647 && ($index = -2147483648));
            }
            my $after = $index;
            while ($index < length($value) && (($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) ge "0" && (($index) >= 0 && ($index) < length($value) ? substr($value, $index, 1) : java::lang::Object::jsioobe($index, $value)) le "9") {
                (++$index > 2147483647 && ($index = -2147483648));
            }
            if ($index == $after) {
                $index = $exp;
            }
        }
        return ((($index) <= length($value) && ($index) >= 0 ? substr($value, 0, ($index)) : java::lang::Object::jsubstring($value, 0, ($index))) + 0);
}


sub digits {
    my ($self, $value, $size) = @_;
        my $text = ("" . ($value));
        return (length($text) < $size ? ((($size - length($text)) <= length("000") && ($size - length($text)) >= 0 ? substr("000", 0, ($size - length($text))) : java::lang::Object::jsubstring("000", 0, ($size - length($text)))) // 'null') . ($text // 'null') : $text);
}


# throws Exception
sub text {
    my ($self, $value) = @_;
        my $expression = 'org::allbinary::game::canvas::GDInstructionOperands'->term($value);
        if ((length($expression) == 0) || ($expression eq "EMPTY_STRING")) {
            return "";
        }
        my $plus = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($expression, "+");
        if ($plus > 0) {
            return ($self->text((($plus) <= length($expression) && ($plus) >= 0 ? substr($expression, 0, ($plus)) : java::lang::Object::jsubstring($expression, 0, ($plus)))) // 'null') . ($self->text((($plus + 1) >= 0 && ($plus + 1) <= length($expression) ? substr($expression, ($plus + 1)) : java::lang::Object::jsubstring($expression, ($plus + 1)))) // 'null');
        }
        if ((index($expression, "\"") == 0)) {
            return 'org::allbinary::game::canvas::GDInstructionOperands'->unquote($expression);
        }
        if ((substr($expression, -length(".ClickedButtonId()")) eq ".ClickedButtonId()")) {
            my $objectName = 'org::allbinary::game::canvas::GDInstructionOperands'->path(do { my $js = $expression; my $jsb = 0; my $jse = index($expression, ".ClickedButtonId()"); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) });
            return $self->{state}->{titleClicks}->getOrDefault($objectName, "");
        }
        my $open = index($expression, "(");
        if ($open >= 0 && (substr($expression, -length(")")) eq ")")) {
            my $function = (($open) <= length($expression) && ($open) >= 0 ? substr($expression, 0, ($open)) : java::lang::Object::jsubstring($expression, 0, ($open)));
            my $arg = ((($open + 1) >= 0 && (length($expression) - 1) <= length($expression) && ($open + 1) <= (length($expression) - 1) ? substr($expression, ($open + 1), (length($expression) - 1) - ($open + 1)) : java::lang::Object::jsubstring($expression, ($open + 1), (length($expression) - 1))) =~ s/^\s+|\s+$//gr);
            if ((index($function, "DialogueTree::") == 0)) {
                my $operation = 'org::allbinary::game::canvas::GDInstructionOperands'->term(((length("DialogueTree::")) >= 0 && (length("DialogueTree::")) <= length($function) ? substr($function, (length("DialogueTree::"))) : java::lang::Object::jsubstring($function, (length("DialogueTree::")))));
                if (("Option" eq ($operation // "\x{110000}"))) {
                    return $self->{state}->{dialogue}->option(java::lang::Object::jd2i($self->number($arg)));
                }
                if (("OptionsCount" eq ($operation // "\x{110000}"))) {
                    return ("" . ($self->{state}->{dialogue}->optionCount()));
                }
                return $self->{state}->{dialogue}->expression($operation, 'org::allbinary::game::canvas::GDInstructionOperands'->unquote($arg));
            }
            if ((substr($function, -length(".PickedChoice")) eq ".PickedChoice") || (substr($function, -length(".FocusedChoice")) eq ".FocusedChoice") || (substr($function, -length(".Speaker")) eq ".Speaker") || (substr($function, -length(".Portrait")) eq ".Portrait")) {
                $self->collect(do { my $js = $function; my $jsb = 0; my $jse = index($function, "."); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) }, $self->{other});
                if (!($self->{other}->isEmpty())) {
                    my $box = $self->sourceLayer($self->{other})->{dialogueBox};
                    if (!java::lang::Object::jsame($box, ($org::allbinary::game::canvas::GDDialogueBox::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDDialogueBox', 'EMPTY')))
            ) {
                        if ((substr($function, -length(".PickedChoice")) eq ".PickedChoice")) {
                            return $box->picked($self->{state}->frameIndex());
                        }
                        if ((substr($function, -length(".FocusedChoice")) eq ".FocusedChoice")) {
                            return $box->focusedChoice();
                        }
                        if ((substr($function, -length(".Speaker")) eq ".Speaker")) {
                            return $box->speaker();
                        }
                        return $box->portrait();
                    }
                }
            }
            if ((substr($function, -length(".SelectedItem")) eq ".SelectedItem") || (substr($function, -length(".LockedItemChoice")) eq ".LockedItemChoice") || (substr($function, -length(".FocusedItem")) eq ".FocusedItem")) {
                $self->collect(do { my $js = $function; my $jsb = 0; my $jse = index($function, "."); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) }, $self->{other});
                if ($self->{other}->isEmpty()) {
                    return "";
                }
                my $owner = $self->sourceLayer($self->{other});
                if (!java::lang::Object::jsame($owner->{characterSelector}, ($org::allbinary::game::canvas::GDCharacterSelector::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDCharacterSelector', 'EMPTY')))
            ) {
                    if ((substr($function, -length(".LockedItemChoice")) eq ".LockedItemChoice")) {
                        return $owner->{characterSelector}->lockedChoice();
                    }
                    if ((substr($function, -length(".FocusedItem")) eq ".FocusedItem")) {
                        return $owner->{characterSelector}->focused();
                    }
                    return $owner->{characterSelector}->selected();
                }
                return $self->variableText($owner->{gdObject}, "SelectedItemId");
            }
            if ((substr($function, -length(".ItemIcon")) eq ".ItemIcon") || (substr($function, -length(".EquippedItem")) eq ".EquippedItem") || (substr($function, -length(".FailureReason")) eq ".FailureReason")) {
                $self->collect(do { my $js = $function; my $jsb = 0; my $jse = index($function, "."); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) }, $self->{other});
                if ($self->{other}->isEmpty()) {
                    return "";
                }
                my $shop = $self->{other}->get(0)->{shop};
                if ((substr($function, -length(".FailureReason")) eq ".FailureReason")) {
                    return $shop->failure();
                }
                return ((substr($function, -length(".ItemIcon")) eq ".ItemIcon") ? $shop->image($self->text($arg)) : $shop->equipped($self->text($arg)));
            }
            if (($function eq "SettingsDialog::ChoiceValue") || ($function eq "SettingsDialog::this.gdUtil.ChoiceValue")) {
                return $self->{state}->{dialogs}->label($self->text($arg));
            }
            if ((index($function, ".Swipe::") >= 0) && (substr($function, -length("Average4Direction")) eq "Average4Direction")) {
                return $self->{state}->{objectSwipe}->average(0);
            }
            if ((index($function, ".Swipe::") >= 0) && (substr($function, -length("Average8Direction")) eq "Average8Direction")) {
                return $self->{state}->{objectSwipe}->average(1);
            }
            my ($globalTextPath, $comma, $source, $values, $end, $split, $original, $begin, $length, $layoutComma, $millis, $clock); for my $switch_value ($function) {
                my $switch_start = 27;
                    $switch_start = 0 if $switch_value eq "";
                    $switch_start = 1 if $switch_value eq "FileSystem.DesktopPath";
                    $switch_start = 1 if $switch_value eq "FileSystem::DesktopPath";
                    $switch_start = 1 if $switch_value eq "FileSystem::this.gdUtil.DesktopPath";
                    $switch_start = 2 if $switch_value eq "FileSystem.DocumentsPath";
                    $switch_start = 2 if $switch_value eq "FileSystem::DocumentsPath";
                    $switch_start = 2 if $switch_value eq "FileSystem::this.gdUtil.DocumentsPath";
                    $switch_start = 3 if $switch_value eq "FileSystem.PathDelimiter";
                    $switch_start = 3 if $switch_value eq "FileSystem::PathDelimiter";
                    $switch_start = 3 if $switch_value eq "FileSystem::this.gdUtil.PathDelimiter";
                    $switch_start = 4 if $switch_value eq "LastPressedKey";
                    $switch_start = 5 if $switch_value eq "Toolbar::SelectedTool";
                    $switch_start = 5 if $switch_value eq "Toolbar::this.gdUtil.SelectedTool";
                    $switch_start = 6 if $switch_value eq "NewLine";
                    $switch_start = 7 if $switch_value eq "GetArgumentAsString";
                    $switch_start = 8 if $switch_value eq "VariableString";
                    $switch_start = 9 if $switch_value eq "GlobalVariableString";
                    $switch_start = 10 if $switch_value eq "Choose::RandomString";
                    $switch_start = 10 if $switch_value eq "Choose::this.gdUtil.RandomString";
                    $switch_start = 11 if $switch_value eq "ArrayTools::Join";
                    $switch_start = 11 if $switch_value eq "ArrayTools::this.gdUtil.Join";
                    $switch_start = 12 if $switch_value eq "SubStr";
                    $switch_start = 13 if $switch_value eq "VoiceRecognition::RetrieveStatus";
                    $switch_start = 13 if $switch_value eq "VoiceRecognition::this.gdUtil.RetrieveStatus";
                    $switch_start = 14 if $switch_value eq "VoiceRecognition::RetrieveError";
                    $switch_start = 14 if $switch_value eq "VoiceRecognition::this.gdUtil.RetrieveError";
                    $switch_start = 15 if $switch_value eq "VoiceRecognition::RetrievetResultText";
                    $switch_start = 15 if $switch_value eq "VoiceRecognition::this.gdUtil.RetrievetResultText";
                    $switch_start = 16 if $switch_value eq "Gamepads::this.gdUtil.GamepadType";
                    $switch_start = 17 if $switch_value eq "Gamepads::this.gdUtil.LastButtonString";
                    $switch_start = 18 if $switch_value eq "CommonUtils::this.gdUtil.ToLocaleString";
                    $switch_start = 19 if $switch_value eq "TimeFormatter::ClipTime";
                    $switch_start = 19 if $switch_value eq "TimeFormatter::this.gdUtil.ClipTime";
                    $switch_start = 20 if $switch_value eq "TimeFormatter::this.gdUtil.SecondsToHHMMSS000";
                    $switch_start = 21 if $switch_value eq "PlayerAuthentication::this.gdUtil.Username";
                    $switch_start = 22 if $switch_value eq "SwipeGesture::Layer";
                    $switch_start = 22 if $switch_value eq "SwipeGesture::this.gdUtil.Layer";
                    $switch_start = 23 if $switch_value eq "LargeNumberToString";
                    $switch_start = 23 if $switch_value eq "ToString";
                    $switch_start = 24 if $switch_value eq "PlayingCard::Color";
                    $switch_start = 24 if $switch_value eq "PlayingCard::this.gdUtil.Color";
                    $switch_start = 25 if $switch_value eq "ColorConversion::HslToRgb";
                    $switch_start = 25 if $switch_value eq "ColorConversion::this.gdUtil.HslToRgb";
                    $switch_start = 26 if $switch_value eq "ColorConversion::RgbMean";
                    $switch_start = 26 if $switch_value eq "ColorConversion::this.gdUtil.RgbMean";
                if ($switch_start <= 0) {
                    return $self->text($arg);
                }
                if ($switch_start <= 1) {
                    return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDDirectories'} // java::lang::Object::jload('org::allbinary::game::canvas::GDDirectories'))->getInstance()->desktopPath();
                }
                if ($switch_start <= 2) {
                    return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDDirectories'} // java::lang::Object::jload('org::allbinary::game::canvas::GDDirectories'))->getInstance()->documentsPath();
                }
                if ($switch_start <= 3) {
                    return ("" . ((($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileSystem'))->PathDelimiter() // 'null')));
                }
                if ($switch_start <= 4) {
                    return $self->{state}->lastPressedKey();
                }
                if ($switch_start <= 5) {
                    return $self->{state}->{selectedTool};
                }
                if ($switch_start <= 6) {
                    return "\n";
                }
                if ($switch_start <= 7) {
                    return 'org::allbinary::game::canvas::GDInstructionOperands'->stringValue($self->{arguments}->getOrDefault('org::allbinary::game::canvas::GDInstructionOperands'->unquote($arg), ""));
                }
                if ($switch_start <= 8) {
                    return $self->variableText($self->scope($arg), ((index($arg, "[") >= 0) ? $self->structurePath($arg) : 'org::allbinary::game::canvas::GDInstructionOperands'->path($arg)));
                }
                if ($switch_start <= 9) {
                    $globalTextPath = ((index($arg, "][") >= 0) || (index($arg, ".") >= 0) ? $self->structurePath($arg) : 'org::allbinary::game::canvas::GDInstructionOperands'->path($arg));
                    if ($self->{game}->{implicitStructureStrings}->containsKey($globalTextPath)) {
                        return $self->{game}->{implicitStructureStrings}->get($globalTextPath);
                    }
                    return $self->variableText($self->{game}, $globalTextPath);
                }
                if ($switch_start <= 10) {
                    return $self->choose($arg);
                }
                if ($switch_start <= 11) {
                    $comma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    $source = ((($comma) <= length($arg) && ($comma) >= 0 ? substr($arg, 0, ($comma)) : java::lang::Object::jsubstring($arg, 0, ($comma))) =~ s/^\s+|\s+$//gr);
                    $values = $self->{variables}->get($self->scope($source), 'org::allbinary::game::canvas::GDInstructionOperands'->path($source));
                    if (!(((ref($values) eq 'ARRAY')))) {
                        return "";
                    }
                    return 'String'->join($self->text((($comma + 1) >= 0 && ($comma + 1) <= length($arg) ? substr($arg, ($comma + 1)) : java::lang::Object::jsubstring($arg, ($comma + 1)))), $values);
                }
                if ($switch_start <= 12) {
                    $end = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    $split = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($end) <= length($arg) && ($end) >= 0 ? substr($arg, 0, ($end)) : java::lang::Object::jsubstring($arg, 0, ($end))), ",");
                    $original = $self->text((($split) <= length($arg) && ($split) >= 0 ? substr($arg, 0, ($split)) : java::lang::Object::jsubstring($arg, 0, ($split))));
                    $begin = List::Util::min(length($original), List::Util::max(0, java::lang::Object::jd2i($self->number((($split + 1) >= 0 && ($end) <= length($arg) && ($split + 1) <= ($end) ? substr($arg, ($split + 1), ($end) - ($split + 1)) : java::lang::Object::jsubstring($arg, ($split + 1), ($end)))))));
                    $length = List::Util::max(0, java::lang::Object::jd2i($self->number((($end + 1) >= 0 && ($end + 1) <= length($arg) ? substr($arg, ($end + 1)) : java::lang::Object::jsubstring($arg, ($end + 1))))));
                    return do { my $js = $original; my $jsb = $begin; my $jse = $begin + List::Util::min($length, ((((length($original) - $begin) & 4294967295) ^ 2147483648) - 2147483648)); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) };
                }
                if ($switch_start <= 13) {
                    return $self->{state}->{voiceRecognition}->status();
                }
                if ($switch_start <= 14) {
                    return $self->{state}->{voiceRecognition}->error();
                }
                if ($switch_start <= 15) {
                    return $self->{state}->{voiceRecognition}->result();
                }
                if ($switch_start <= 16) {
                    return $self->{state}->gamepadType(java::lang::Object::jd2i($self->number($arg)));
                }
                if ($switch_start <= 17) {
                    $layoutComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    return $self->{state}->lastGamepadButton(java::lang::Object::jd2i($self->number((($layoutComma) <= length($arg) && ($layoutComma) >= 0 ? substr($arg, 0, ($layoutComma)) : java::lang::Object::jsubstring($arg, 0, ($layoutComma))))), $self->text((($layoutComma + 1) >= 0 && ($layoutComma + 1) <= length($arg) ? substr($arg, ($layoutComma + 1)) : java::lang::Object::jsubstring($arg, ($layoutComma + 1)))));
                }
                if ($switch_start <= 18) {
                    return 'java::text::NumberFormat'->getNumberInstance()->format($self->number($arg));
                }
                if ($switch_start <= 19) {
                    {;
                        my $seconds = List::Util::max(0, java::lang::Object::jround_long($self->number($arg)));
                        my $partial = ($self->digits(do { use integer; do { use integer; $seconds / 60 } % 60 }, 2) // 'null') . ":" . ($self->digits(do { use integer; $seconds % 60 }, 2) // 'null');
                        return ($seconds < 3600 ? $partial : ($self->digits(do { use integer; $seconds / 3600 }, 2) // 'null') . ":" . ($partial // 'null'));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 20) {
                    $millis = 'Math'->floorMod(java::lang::Object::jd2l(($self->number($arg) * 1000.0)), 86400000);
                    $clock = ($self->digits(do { use integer; $millis / 3600000 }, 2) // 'null') . ":" . ($self->digits(do { use integer; do { use integer; $millis / 60000 } % 60 }, 2) // 'null') . ":" . ($self->digits(do { use integer; do { use integer; $millis / 1000 } % 60 }, 2) // 'null') . "." . ($self->digits(do { use integer; $millis % 1000 }, 3) // 'null');
                    return ($millis < 3600000 ? (3 <= length($clock) ? substr($clock, 3) : java::lang::Object::jsubstring($clock, 3)) : $clock);
                }
                if ($switch_start <= 21) {
                    return "";
                }
                if ($switch_start <= 22) {
                    return $self->{state}->{swipe}->{layer};
                }
                if ($switch_start <= 23) {
                    return 'org::allbinary::game::canvas::GDInstructionOperands'->stringValue($self->number($arg));
                }
                if ($switch_start <= 24) {
                    return 'org::allbinary::game::canvas::GDInstructionOperands'->cardColor($self->number($arg));
                }
                if ($switch_start <= 25) {
                    return $self->hslToRgb($arg);
                }
                if ($switch_start <= 26) {
                    return $self->rgbMean($arg);
                }
                if ($switch_start <= 27) {
                    if ((substr($function, -length(".VariableString")) eq ".VariableString") && (0 + $self->{selected}) < $self->{selection}->size()) {
                        my $anyType = $self->{selection}->get($self->{selected})->{gdObject};
                        if (($function eq ($anyType->{name} // 'null') . ".VariableString")) {
                            return $self->variableText($anyType, 'org::allbinary::game::canvas::GDInstructionOperands'->path($arg));
                        }
                    }
                    if ((substr($function, -length(".AnimationName")) eq ".AnimationName")) {
                        $self->collect(((length($function) - length(".AnimationName")) <= length($function) && (length($function) - length(".AnimationName")) >= 0 ? substr($function, 0, (length($function) - length(".AnimationName"))) : java::lang::Object::jsubstring($function, 0, (length($function) - length(".AnimationName")))), $self->{other});
                        if ($self->{other}->isEmpty()) {
                            return "";
                        }
                        my $anyType = $self->sourceLayer($self->{other})->{gdObject};
                        return $anyType->getAnimationFromIndex($anyType->{animation});
                    }
                    if ((substr($function, -length(".ObjectName")) eq ".ObjectName")) {
                        $self->collect(((length($function) - length(".ObjectName")) <= length($function) && (length($function) - length(".ObjectName")) >= 0 ? substr($function, 0, (length($function) - length(".ObjectName"))) : java::lang::Object::jsubstring($function, 0, (length($function) - length(".ObjectName")))), $self->{other});
                        return ($self->{other}->isEmpty() ? "" : $self->{other}->get(0)->{gdObject}->{name});
                    }
                    if ((substr($function, -length(".String")) eq ".String")) {
                        $self->collect(((length($function) - length(".String")) <= length($function) && (length($function) - length(".String")) >= 0 ? substr($function, 0, (length($function) - length(".String"))) : java::lang::Object::jsubstring($function, 0, (length($function) - length(".String")))), $self->{other});
                        return ($self->{other}->isEmpty() ? "" : $self->{other}->get(0)->Text());
                    }
                    if ((substr($function, -length("GDGameLayer.Text")) eq "GDGameLayer.Text")) {
                        $self->collect(((length($function) - length("GDGameLayer.Text")) <= length($function) && (length($function) - length("GDGameLayer.Text")) >= 0 ? substr($function, 0, (length($function) - length("GDGameLayer.Text"))) : java::lang::Object::jsubstring($function, 0, (length($function) - length("GDGameLayer.Text")))), $self->{other});
                        return ($self->{other}->isEmpty() ? "" : $self->sourceLayer($self->{other})->Text());
                    }
                    if ((substr($function, -length(".VariableString")) eq ".VariableString")) {
                        return $self->objectText(do { my $js = $function; my $jsb = 0; my $jse = index($function, "."); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) }, $arg);
                    }
                    if ((substr($function, -length(".Animation::Name")) eq ".Animation::Name") || (substr($function, -length(".Animation::this.gdUtil.Name")) eq ".Animation::this.gdUtil.Name")) {
                        $self->collect(do { my $js = $function; my $jsb = 0; my $jse = index($function, "."); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) }, $self->{other});
                        if ($self->{other}->isEmpty()) {
                            return "";
                        }
                        my $animated = $self->sourceLayer($self->{other})->{gdObject};
                        return $animated->getAnimationFromIndex($animated->{animation});
                    }
                    if ((substr($function, -length(".AnimationName")) eq ".AnimationName")) {
                        $self->collect(((length($function) - length(".AnimationName")) <= length($function) && (length($function) - length(".AnimationName")) >= 0 ? substr($function, 0, (length($function) - length(".AnimationName"))) : java::lang::Object::jsubstring($function, 0, (length($function) - length(".AnimationName")))), $self->{other});
                        if ($self->{other}->isEmpty()) {
                            return "";
                        }
                        my $anyType = $self->sourceLayer($self->{other})->{gdObject};
                        return $anyType->getAnimationFromIndex($anyType->{animation});
                    }
                    if ((substr($function, -length(".ObjectName")) eq ".ObjectName")) {
                        if (!((length($self->{state}->{clickedObject}) == 0))) {
                            return $self->{state}->{clickedObject};
                        }
                        $self->collect(((length($function) - 11) <= length($function) && (length($function) - 11) >= 0 ? substr($function, 0, (length($function) - 11)) : java::lang::Object::jsubstring($function, 0, (length($function) - 11))), $self->{other});
                        return ($self->{other}->isEmpty() ? "" : $self->{other}->get(0)->{gdObject}->{name});
                    }
                    if ((substr($function, -length(".Layer")) eq ".Layer")) {
                        my $name = ((length($function) - 6) <= length($function) && (length($function) - 6) >= 0 ? substr($function, 0, (length($function) - 6)) : java::lang::Object::jsubstring($function, 0, (length($function) - 6)));
                        if ((Scalar::Util::blessed($self->{arguments}->get($name)) && $self->{arguments}->get($name)->isa('org::allbinary::game::layer::GDGameLayer'))) {
                            return ($self->{arguments}->get($name))->{gdObject}->{gdLayerName};
                        }
                        if ((0 + $self->{selected}) < $self->{selection}->size() && ($name eq ($self->{selection}->get($self->{selected})->{gdObject}->{name} // "\x{110000}"))) {
                            return $self->{selection}->get($self->{selected})->{gdObject}->{gdLayerName};
                        }
                        $self->collect($name, $self->{other});
                        return ($self->{other}->isEmpty() ? "" : $self->{other}->get(0)->{gdObject}->{gdLayerName});
                    }
                    return 'org::allbinary::game::canvas::GDInstructionOperands'->stringValue($self->number($expression));
                }
            }
        }
        if ($self->{state}->{eventNumbers}->containsKey($expression)) {
            return 'org::allbinary::game::canvas::GDInstructionOperands'->stringValue($self->{state}->{eventNumbers}->get($expression));
        }
        if ($self->{arguments}->containsKey($expression)) {
            return 'org::allbinary::game::canvas::GDInstructionOperands'->stringValue($self->{arguments}->get($expression));
        }
        my $name = 'org::allbinary::game::canvas::GDInstructionOperands'->path($expression);
        my $separator = index($expression, ".");
        if ($separator > 0 && !((index($expression, "this.") == 0)) && !((index($expression, "globals.") == 0)) && !((index($expression, "gameGlobals.") == 0))) {
            $self->collect((($separator) <= length($expression) && ($separator) >= 0 ? substr($expression, 0, ($separator)) : java::lang::Object::jsubstring($expression, 0, ($separator))), $self->{other});
            if (!($self->{other}->isEmpty())) {
                my $data = $self->sourceLayer($self->{other})->{gdObject};
                my $property = (($separator + 1) >= 0 && ($separator + 1) <= length($expression) ? substr($expression, ($separator + 1)) : java::lang::Object::jsubstring($expression, ($separator + 1)));
                my $arrayStart = index($property, "[");
                if ($arrayStart > 0 && (substr($property, -length("]")) eq "]") && $self->{variables}->has($data, (($arrayStart) <= length($property) && ($arrayStart) >= 0 ? substr($property, 0, ($arrayStart)) : java::lang::Object::jsubstring($property, 0, ($arrayStart))))) {
                    return $self->variableText($data, $property);
                }
                if ($self->{variables}->has($data, $property)) {
                    return $self->variableText($data, $property);
                }
            }
        }
        my $bracket = index($name, "[");
        if ($bracket > 0 && (substr($name, -length("]")) eq "]") && $self->{variables}->has($self->owner($name), (($bracket) <= length($name) && ($bracket) >= 0 ? substr($name, 0, ($bracket)) : java::lang::Object::jsubstring($name, 0, ($bracket))))) {
            return $self->variableText($self->owner($name), $name);
        }
        my $close = index($name, "].", (((($bracket + 1) & 4294967295) ^ 2147483648) - 2147483648));
        if ($bracket > 0 && $close > $bracket) {
            my $index = java::lang::Object::jd2i($self->number((($bracket + 1) >= 0 && ($close) <= length($name) && ($bracket + 1) <= ($close) ? substr($name, ($bracket + 1), ($close) - ($bracket + 1)) : java::lang::Object::jsubstring($name, ($bracket + 1), ($close)))));
            my $field = ((($bracket + 1) <= length($name) && ($bracket + 1) >= 0 ? substr($name, 0, ($bracket + 1)) : java::lang::Object::jsubstring($name, 0, ($bracket + 1))) // 'null') . $index . ((($close) >= 0 && ($close) <= length($name) ? substr($name, ($close)) : java::lang::Object::jsubstring($name, ($close))) // 'null');
            if ($self->{state}->{structureStrings}->containsKey($field)) {
                return $self->{state}->{structureStrings}->get($field);
            }
            my $childPath = $self->structurePath($field);
            my $childOwner = $self->scope($expression);
            if ($self->{variables}->has($childOwner, $childPath)) {
                return $self->variableText($childOwner, $childPath);
            }
        }
        my $scope = $self->scope($expression);
        if ($self->{variables}->has($scope, $name)) {
            return $self->variableText($scope, $name);
        }
        my $field = index($expression, ".");
        if ($field > 0 && 'Character'->isJavaIdentifierStart((0 < length($expression) ? substr($expression, 0, 1) : java::lang::Object::jsioobe(0, $expression)))) {
            return $self->objectText((($field) <= length($expression) && ($field) >= 0 ? substr($expression, 0, ($field)) : java::lang::Object::jsubstring($expression, 0, ($field))), ((($field // 'null') . 1) >= 0 && (($field // 'null') . 1) <= length($expression) ? substr($expression, (($field // 'null') . 1)) : java::lang::Object::jsubstring($expression, (($field // 'null') . 1))));
        }
        return $expression;
}


# throws Exception
sub numericVariable {
    my ($self, $scope, $path) = @_;
        if (java::lang::Object::jsame($scope, $self->{scene})
             && $self->{state}->{sliderNumbers}->containsKey($path)) {
            return $self->{state}->{sliderNumbers}->get($path);
        }
        if (!($self->{variables}->has($scope, $path))) {
            return 0.0;
        }
        my $value = $self->{variables}->get($scope, $path);
        if ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value))) {
            return (($value) // java::lang::Object::jnpe());
        }
        if ((Scalar::Util::blessed($value) && $value->isa('Boolean'))) {
            return (java::lang::Object::jequals(1, $value) ? 1 : 0);
        }
        my $literal = (java::lang::Object::jstring($value) =~ s/^\s+|\s+$//gr);
        if ((length($literal) == 0)) {
            return 0.0;
        }
        return ($literal + 0);
}


# throws Exception
sub behaviorValue {
    my ($self, $layer, $function, $argument) = @_;
        my $method = join("::", split(quotemeta("::this.gdUtil."), $function, -1));
        if ((index($method, ".PlayingCard::") >= 0)) {
            return 'org::allbinary::game::canvas::GDInstructionOperands'->cardNumber($self->cardId($layer, "PlayingCard"), do { my $js = $method; my $jsb = rindex($method, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) });
        }
        if ((substr($method, -length("::AimingAngle")) eq "::AimingAngle")) {
            return $layer->{gdObject}->turret(do { my $js = $method; my $jsb = index($method, ".") + 1; my $jse = index($method, "::"); $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) })->angle();
        }
        if ((substr($method, -length(".PathPainter::IntersectionX")) eq ".PathPainter::IntersectionX") || (substr($method, -length(".PathPainter::IntersectionY")) eq ".PathPainter::IntersectionY")) {
            if ($self->{state}->{fieldPaths}->containsKey($layer)) {
                my $path = $self->{state}->{fieldPaths}->get($layer);
                return ((substr($method, -length("IntersectionX")) eq "IntersectionX") ? $path->{hitX} : $path->{hitY});
            }
            my $field = "__behavior.PathPainter.MarchingSquare" . (do { my $js = $method; my $jsb = index($method, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) } // 'null');
            if ($self->{variables}->has($layer->{gdObject}, $field)) {
                return $self->numericVariable($layer->{gdObject}, $field);
            }
        }
        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unknown behavior expression " . ($function // 'null'));
}


# throws Exception
sub groupCenter {
    my ($self, $group, $horizontal) = @_;
        my $layers = 'java::util::ArrayList'->new();
        $self->collect(($group =~ s/^\s+|\s+$//gr), $layers);
        my $min = (9**9**9);
        my $max = (-9**9**9);
        for my $layer (@{java::lang::Object::jforeach($layers)}) {
            if ($layer->isDestroyed()) {
                next;
            }
            $min = java::lang::Object::jfmin($min, 'org::allbinary::game::canvas::GDInstructionOperands'->property($layer->{gdObject}, ($horizontal ? "BoundingBoxLeft" : "BoundingBoxTop")));
            $max = java::lang::Object::jfmax($max, 'org::allbinary::game::canvas::GDInstructionOperands'->property($layer->{gdObject}, ($horizontal ? "BoundingBoxRight" : "BoundingBoxBottom")));
        }
        return ($min <= $max ? ($min + $max) * 0.5 : 0);
}


# throws Exception
sub betweenPositions {
    my ($self, $coordinates, $distance) = @_;
        my $third = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($coordinates, ",");
        my $second = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($third) <= length($coordinates) && ($third) >= 0 ? substr($coordinates, 0, ($third)) : java::lang::Object::jsubstring($coordinates, 0, ($third))), ",");
        my $first = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($second) <= length($coordinates) && ($second) >= 0 ? substr($coordinates, 0, ($second)) : java::lang::Object::jsubstring($coordinates, 0, ($second))), ",");
        my $x1 = $self->number((($first) <= length($coordinates) && ($first) >= 0 ? substr($coordinates, 0, ($first)) : java::lang::Object::jsubstring($coordinates, 0, ($first))));
        my $y1 = $self->number((($first + 1) >= 0 && ($second) <= length($coordinates) && ($first + 1) <= ($second) ? substr($coordinates, ($first + 1), ($second) - ($first + 1)) : java::lang::Object::jsubstring($coordinates, ($first + 1), ($second))));
        my $x2 = $self->number((($second + 1) >= 0 && ($third) <= length($coordinates) && ($second + 1) <= ($third) ? substr($coordinates, ($second + 1), ($third) - ($second + 1)) : java::lang::Object::jsubstring($coordinates, ($second + 1), ($third))));
        my $y2 = $self->number((($third + 1) >= 0 && ($third + 1) <= length($coordinates) ? substr($coordinates, ($third + 1)) : java::lang::Object::jsubstring($coordinates, ($third + 1))));
        if ($distance) {
            return 'Math'->hypot($x2 - $x1, $y2 - $y1);
        }
        return ((atan2($y2 - $y1, $x2 - $x1)) * 180 / 3.14159265358979);
}


# throws Exception
sub number {
    my ($self, $value) = @_;
        my $expression = 'org::allbinary::game::canvas::GDInstructionOperands'->term($value);
        if ((length($expression) == 0)) {
            return 0.0;
        }
        if (($expression eq "gameTickTimeDelayHelper.startTime") || ($expression eq "this.gameTickTimeDelayHelper.startTime")) {
            return $self->{util}->{globalsGameTickTimeDelayHelper}->{startTime};
        }
        try {
            return ($expression + 0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::NumberFormatException')) { my $notLiteral = $jexception;
            } else { die $jexception; }}
        my $split = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($expression, "+-");
        if ($split < 0) {
            $split = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($expression, "*/");
        }
        if ($split > 0) {
            my $left = $self->number((($split) <= length($expression) && ($split) >= 0 ? substr($expression, 0, ($split)) : java::lang::Object::jsubstring($expression, 0, ($split))));
            my $right = $self->number((($split + 1) >= 0 && ($split + 1) <= length($expression) ? substr($expression, ($split + 1)) : java::lang::Object::jsubstring($expression, ($split + 1))));
            for my $switch_value ((($split) >= 0 && ($split) < length($expression) ? substr($expression, $split, 1) : java::lang::Object::jsioobe($split, $expression))) {
                my $switch_start = 3;
                    $switch_start = 0 if $switch_value eq "+";
                    $switch_start = 1 if $switch_value eq "-";
                    $switch_start = 2 if $switch_value eq "*";
                if ($switch_start <= 0) {
                    return $left + $right;
                }
                if ($switch_start <= 1) {
                    return $left - $right;
                }
                if ($switch_start <= 2) {
                    return $left * $right;
                }
                if ($switch_start <= 3) {
                    return do { my $jl = $left; my $jr = $right; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                }
            }
        }
        if ((index($expression, "-") == 0)) {
            return -$self->number((1 <= length($expression) ? substr($expression, 1) : java::lang::Object::jsubstring($expression, 1)));
        }
        my $open = index($expression, "(");
        if ($open >= 0 && (substr($expression, -length(")")) eq ")")) {
            my $function = (($open) <= length($expression) && ($open) >= 0 ? substr($expression, 0, ($open)) : java::lang::Object::jsubstring($expression, 0, ($open)));
            my $arg = (($open + 1) >= 0 && (length($expression) - 1) <= length($expression) && ($open + 1) <= (length($expression) - 1) ? substr($expression, ($open + 1), (length($expression) - 1) - ($open + 1)) : java::lang::Object::jsubstring($expression, ($open + 1), (length($expression) - 1)));
            if ((index($function, ".Swipe::") >= 0)) {
                return $self->{state}->{objectSwipe}->measure($function);
            }
            if ((index($function, "SwipeGesture::") == 0)) {
                return $self->{state}->{swipe}->value($function, $self->{state}->sceneTime());
            }
            my ($axes, $centerX, $mouseLayerX, $centerY, $mouseLayerY, $divider, $lhs, $rhs, $weight, $boundary, $from, $last, $first, $idExpression, $touchSeparator, $touchId, $moduloComma, $divisor, $powerComma, $pixelComma, $px, $py, $roundSeparator, $precision, $stepSeparator, $limitSeparator, $floatComma, $comma, $angleSeparator, $axis, $music, $splitAt, $sourceName, $items, $sought, $separator, $inventoryName, $itemName, $dot); for my $switch_value ($function) {
                my $switch_start = 103;
                    $switch_start = 0 if $switch_value eq "Gamepads::GamepadCount";
                    $switch_start = 0 if $switch_value eq "Gamepads::this.gdUtil.GamepadCount";
                    $switch_start = 1 if $switch_value eq "SpriteMultitouchJoystick::StickAngle";
                    $switch_start = 1 if $switch_value eq "SpriteMultitouchJoystick::this.gdUtil.StickAngle";
                    $switch_start = 1 if $switch_value eq "SpriteMultitouchJoystick::StickForce";
                    $switch_start = 1 if $switch_value eq "SpriteMultitouchJoystick::this.gdUtil.StickForce";
                    $switch_start = 2 if $switch_value eq "Gamepads::StickAngle";
                    $switch_start = 2 if $switch_value eq "Gamepads::this.gdUtil.StickAngle";
                    $switch_start = 2 if $switch_value eq "Gamepads::StickForce";
                    $switch_start = 2 if $switch_value eq "Gamepads::this.gdUtil.StickForce";
                    $switch_start = 3 if $switch_value eq "Gamepads::LastButtonID";
                    $switch_start = 3 if $switch_value eq "Gamepads::this.gdUtil.LastButtonID";
                    $switch_start = 4 if $switch_value eq "Gamepads::AxisValue";
                    $switch_start = 4 if $switch_value eq "Gamepads::this.gdUtil.AxisValue";
                    $switch_start = 5 if $switch_value eq "SettingsDialog::NumberValue";
                    $switch_start = 5 if $switch_value eq "SettingsDialog::this.gdUtil.NumberValue";
                    $switch_start = 6 if $switch_value eq "StrFind";
                    $switch_start = 7 if $switch_value eq "StrLength";
                    $switch_start = 8 if $switch_value eq "DistanceBetweenPositions";
                    $switch_start = 9 if $switch_value eq "DeviceSensors::OrientationAlpha";
                    $switch_start = 9 if $switch_value eq "DeviceSensors::this.gdUtil.OrientationAlpha";
                    $switch_start = 10 if $switch_value eq "DeviceSensors::OrientationBeta";
                    $switch_start = 10 if $switch_value eq "DeviceSensors::this.gdUtil.OrientationBeta";
                    $switch_start = 11 if $switch_value eq "DeviceSensors::OrientationGamma";
                    $switch_start = 11 if $switch_value eq "DeviceSensors::this.gdUtil.OrientationGamma";
                    $switch_start = 12 if $switch_value eq "SaveState::TimeSinceLastSave";
                    $switch_start = 12 if $switch_value eq "SaveState::this.gdUtil.TimeSinceLastSave";
                    $switch_start = 13 if $switch_value eq "SaveState::TimeSinceLastLoad";
                    $switch_start = 13 if $switch_value eq "SaveState::this.gdUtil.TimeSinceLastLoad";
                    $switch_start = 14 if $switch_value eq "ToRad";
                    $switch_start = 15 if $switch_value eq "ToDeg";
                    $switch_start = 16 if $switch_value eq "cos";
                    $switch_start = 17 if $switch_value eq "sign";
                    $switch_start = 18 if $switch_value eq "sin";
                    $switch_start = 19 if $switch_value eq "atan2";
                    $switch_start = 20 if $switch_value eq "AngleBetweenPositions";
                    $switch_start = 21 if $switch_value eq "FindCenterOfObjects::CenterOfObjectsX";
                    $switch_start = 21 if $switch_value eq "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX";
                    $switch_start = 21 if $switch_value eq "FindCenterOfObjects::CenterOfObjectsY";
                    $switch_start = 21 if $switch_value eq "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY";
                    $switch_start = 22 if $switch_value eq "DungeonGenerator::RoomID";
                    $switch_start = 22 if $switch_value eq "DungeonGenerator::this.gdUtil.RoomID";
                    $switch_start = 22 if $switch_value eq "DungeonGenerator::NeighborCount";
                    $switch_start = 22 if $switch_value eq "DungeonGenerator::this.gdUtil.NeighborCount";
                    $switch_start = 23 if $switch_value eq "MinesweeperFunctions::NeighborCount";
                    $switch_start = 23 if $switch_value eq "MinesweeperFunctions::this.gdUtil.NeighborCount";
                    $switch_start = 24 if $switch_value eq "Count";
                    $switch_start = 25 if $switch_value eq "";
                    $switch_start = 25 if $switch_value eq "Variable";
                    $switch_start = 25 if $switch_value eq "VariableNumber";
                    $switch_start = 26 if $switch_value eq "GlobalVariable";
                    $switch_start = 27 if $switch_value eq "GetArgumentAsNumber";
                    $switch_start = 28 if $switch_value eq "SceneWindowWidth";
                    $switch_start = 28 if $switch_value eq "CameraWidth";
                    $switch_start = 29 if $switch_value eq "ScreenHeight";
                    $switch_start = 29 if $switch_value eq "SceneWindowHeight";
                    $switch_start = 29 if $switch_value eq "CameraHeight";
                    $switch_start = 30 if $switch_value eq "MouseX";
                    $switch_start = 30 if $switch_value eq "CursorX";
                    $switch_start = 31 if $switch_value eq "MouseY";
                    $switch_start = 31 if $switch_value eq "CursorY";
                    $switch_start = 32 if $switch_value eq "min";
                    $switch_start = 32 if $switch_value eq "max";
                    $switch_start = 33 if $switch_value eq "lerp";
                    $switch_start = 34 if $switch_value eq "clamp";
                    $switch_start = 35 if $switch_value eq "PinchGesture::CurrentCenterX";
                    $switch_start = 35 if $switch_value eq "PinchGesture::this.gdUtil.CurrentCenterX";
                    $switch_start = 36 if $switch_value eq "PinchGesture::CurrentCenterY";
                    $switch_start = 36 if $switch_value eq "PinchGesture::this.gdUtil.CurrentCenterY";
                    $switch_start = 37 if $switch_value eq "StartedTouchOrMouseCount";
                    $switch_start = 37 if $switch_value eq "StartedTouchCount";
                    $switch_start = 38 if $switch_value eq "StartedTouchOrMouseId";
                    $switch_start = 38 if $switch_value eq "StartedTouchId";
                    $switch_start = 39 if $switch_value eq "TouchX";
                    $switch_start = 39 if $switch_value eq "TouchY";
                    $switch_start = 40 if $switch_value eq "ToNumber";
                    $switch_start = 41 if $switch_value eq "sqrt";
                    $switch_start = 42 if $switch_value eq "mod";
                    $switch_start = 43 if $switch_value eq "pow";
                    $switch_start = 44 if $switch_value eq "floor";
                    $switch_start = 45 if $switch_value eq "ReadPixels::this.gdUtil.ReadPixelRed";
                    $switch_start = 45 if $switch_value eq "ReadPixels::this.gdUtil.ReadPixelGreen";
                    $switch_start = 45 if $switch_value eq "ReadPixels::this.gdUtil.ReadPixelBlue";
                    $switch_start = 45 if $switch_value eq "ReadPixels::this.gdUtil.ReadPixelAlpha";
                    $switch_start = 45 if $switch_value eq "ReadPixels::ReadPixelRed";
                    $switch_start = 45 if $switch_value eq "ReadPixels::ReadPixelGreen";
                    $switch_start = 45 if $switch_value eq "ReadPixels::ReadPixelBlue";
                    $switch_start = 45 if $switch_value eq "ReadPixels::ReadPixelAlpha";
                    $switch_start = 46 if $switch_value eq "roundTo";
                    $switch_start = 47 if $switch_value eq "round";
                    $switch_start = 48 if $switch_value eq "ceil";
                    $switch_start = 49 if $switch_value eq "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX";
                    $switch_start = 49 if $switch_value eq "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY";
                    $switch_start = 49 if $switch_value eq "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX";
                    $switch_start = 49 if $switch_value eq "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY";
                    $switch_start = 50 if $switch_value eq "PlayingCard::Value";
                    $switch_start = 50 if $switch_value eq "PlayingCard::this.gdUtil.Value";
                    $switch_start = 50 if $switch_value eq "PlayingCard::SuiteId";
                    $switch_start = 50 if $switch_value eq "PlayingCard::this.gdUtil.SuiteId";
                    $switch_start = 51 if $switch_value eq "PlayingCard::Count";
                    $switch_start = 51 if $switch_value eq "PlayingCard::this.gdUtil.Count";
                    $switch_start = 52 if $switch_value eq "RectangleMovement::DistanceToClosestEdge";
                    $switch_start = 52 if $switch_value eq "RectangleMovement::this.gdUtil.DistanceToClosestEdge";
                    $switch_start = 53 if $switch_value eq "PlayingCard::MaxValue";
                    $switch_start = 53 if $switch_value eq "PlayingCard::this.gdUtil.MaxValue";
                    $switch_start = 54 if $switch_value eq "CurvedMovement::PathEndX";
                    $switch_start = 54 if $switch_value eq "CurvedMovement::PathEndY";
                    $switch_start = 54 if $switch_value eq "CurvedMovement::this.gdUtil.PathEndX";
                    $switch_start = 54 if $switch_value eq "CurvedMovement::this.gdUtil.PathEndY";
                    $switch_start = 55 if $switch_value eq "XFromAngleAndDistance";
                    $switch_start = 55 if $switch_value eq "YFromAngleAndDistance";
                    $switch_start = 56 if $switch_value eq "Choose::RandomNumber";
                    $switch_start = 56 if $switch_value eq "Choose::this.gdUtil.RandomNumber";
                    $switch_start = 57 if $switch_value eq "RandomWithStep";
                    $switch_start = 58 if $switch_value eq "Noise::Seed";
                    $switch_start = 58 if $switch_value eq "Noise::this.gdUtil.Seed";
                    $switch_start = 59 if $switch_value eq "Noise::Simplex2";
                    $switch_start = 59 if $switch_value eq "Noise::this.gdUtil.Simplex2";
                    $switch_start = 60 if $switch_value eq "Noise::Noise2d";
                    $switch_start = 60 if $switch_value eq "Noise::this.gdUtil.Noise2d";
                    $switch_start = 61 if $switch_value eq "ExtendedMath::Map";
                    $switch_start = 61 if $switch_value eq "ExtendedMath::this.gdUtil.Map";
                    $switch_start = 62 if $switch_value eq "RandomFloat";
                    $switch_start = 63 if $switch_value eq "RandomFloatInRange";
                    $switch_start = 64 if $switch_value eq "RandomInRange";
                    $switch_start = 65 if $switch_value eq "Random";
                    $switch_start = 66 if $switch_value eq "DialogueTree::OptionsCount";
                    $switch_start = 66 if $switch_value eq "DialogueTree::this.gdUtil.OptionsCount";
                    $switch_start = 67 if $switch_value eq "AngleDifference";
                    $switch_start = 68 if $switch_value eq "exp";
                    $switch_start = 69 if $switch_value eq "abs";
                    $switch_start = 70 if $switch_value eq "MousePointerLock::MovementX";
                    $switch_start = 70 if $switch_value eq "MousePointerLock::this.gdUtil.MovementX";
                    $switch_start = 70 if $switch_value eq "MousePointerLock::MovementY";
                    $switch_start = 70 if $switch_value eq "MousePointerLock::this.gdUtil.MovementY";
                    $switch_start = 71 if $switch_value eq "MousePointerLock::TouchSpeedFactor";
                    $switch_start = 71 if $switch_value eq "MousePointerLock::this.gdUtil.TouchSpeedFactor";
                    $switch_start = 72 if $switch_value eq "MousePointerLock::TouchX";
                    $switch_start = 72 if $switch_value eq "MousePointerLock::this.gdUtil.TouchX";
                    $switch_start = 72 if $switch_value eq "MousePointerLock::TouchY";
                    $switch_start = 72 if $switch_value eq "MousePointerLock::this.gdUtil.TouchY";
                    $switch_start = 73 if $switch_value eq "WithThreeJS::this.gdUtil.CameraAngle";
                    $switch_start = 74 if $switch_value eq "TimerElapsedTime";
                    $switch_start = 75 if $switch_value eq "Raycaster3D::IntersectionX";
                    $switch_start = 75 if $switch_value eq "Raycaster3D::this.gdUtil.IntersectionX";
                    $switch_start = 76 if $switch_value eq "Raycaster3D::IntersectionY";
                    $switch_start = 76 if $switch_value eq "Raycaster3D::this.gdUtil.IntersectionY";
                    $switch_start = 77 if $switch_value eq "ColorConversion::Hue";
                    $switch_start = 77 if $switch_value eq "ColorConversion::this.gdUtil.Hue";
                    $switch_start = 78 if $switch_value eq "ColorConversion::Saturation";
                    $switch_start = 78 if $switch_value eq "ColorConversion::this.gdUtil.Saturation";
                    $switch_start = 79 if $switch_value eq "ColorConversion::Lightness";
                    $switch_start = 79 if $switch_value eq "ColorConversion::this.gdUtil.Lightness";
                    $switch_start = 80 if $switch_value eq "LinkTools::CostSum";
                    $switch_start = 80 if $switch_value eq "LinkTools::this.gdUtil.CostSum";
                    $switch_start = 81 if $switch_value eq "FPS::FPS";
                    $switch_start = 81 if $switch_value eq "FPS::PreciseFPS";
                    $switch_start = 82 if $switch_value eq "TimeDelta";
                    $switch_start = 83 if $switch_value eq "SoundChannelVolume";
                    $switch_start = 83 if $switch_value eq "MusicChannelVolume";
                    $switch_start = 84 if $switch_value eq "MusicChannelPlayingOffset";
                    $switch_start = 85 if $switch_value eq "TimeFromStart";
                    $switch_start = 86 if $switch_value eq "TimeScale";
                    $switch_start = 87 if $switch_value eq "LayerTimeScale";
                    $switch_start = 88 if $switch_value eq "Time";
                    $switch_start = 89 if $switch_value eq "CameraZoom";
                    $switch_start = 90 if $switch_value eq "CameraX";
                    $switch_start = 90 if $switch_value eq "CameraCenterX";
                    $switch_start = 91 if $switch_value eq "CameraY";
                    $switch_start = 91 if $switch_value eq "CameraCenterY";
                    $switch_start = 92 if $switch_value eq "CameraRotation";
                    $switch_start = 92 if $switch_value eq "VueRotation";
                    $switch_start = 92 if $switch_value eq "CameraAngle";
                    $switch_start = 93 if $switch_value eq "CameraBorderLeft";
                    $switch_start = 94 if $switch_value eq "CameraBorderTop";
                    $switch_start = 95 if $switch_value eq "CameraBorderRight";
                    $switch_start = 96 if $switch_value eq "CameraBorderBottom";
                    $switch_start = 97 if $switch_value eq "ArrayTools::IndexOf";
                    $switch_start = 97 if $switch_value eq "ArrayTools::this.gdUtil.IndexOf";
                    $switch_start = 98 if $switch_value eq "Inventory::Count";
                    $switch_start = 98 if $switch_value eq "Inventories::ItemCount";
                    $switch_start = 98 if $switch_value eq "Inventories::this.gdUtil.ItemCount";
                    $switch_start = 98 if $switch_value eq "Inventories::ItemCapacity";
                    $switch_start = 98 if $switch_value eq "Inventories::this.gdUtil.ItemCapacity";
                    $switch_start = 99 if $switch_value eq "SceneInstancesCount";
                    $switch_start = 100 if $switch_value eq "PickedInstancesCount";
                    $switch_start = 101 if $switch_value eq "VariableChildCount";
                    $switch_start = 102 if $switch_value eq "GlobalVariableChildCount";
                if ($switch_start <= 0) {
                    return $self->{state}->gamepadCount();
                }
                if ($switch_start <= 1) {
                    {;
                        my $separator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                        if ($separator < 0) {
                            return 0.0;
                        }
                        return $self->{state}->touchStick(java::lang::Object::jd2i($self->number((($separator) <= length($arg) && ($separator) >= 0 ? substr($arg, 0, ($separator)) : java::lang::Object::jsubstring($arg, 0, ($separator))))), $self->text((($separator + 1) >= 0 && ($separator + 1) <= length($arg) ? substr($arg, ($separator + 1)) : java::lang::Object::jsubstring($arg, ($separator + 1)))), (substr($function, -length("StickAngle")) eq "StickAngle"));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 2) {
                    {;
                        my $stickComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                        return $self->{state}->stick(java::lang::Object::jd2i($self->number((($stickComma) <= length($arg) && ($stickComma) >= 0 ? substr($arg, 0, ($stickComma)) : java::lang::Object::jsubstring($arg, 0, ($stickComma))))), $self->text((($stickComma + 1) >= 0 && ($stickComma + 1) <= length($arg) ? substr($arg, ($stickComma + 1)) : java::lang::Object::jsubstring($arg, ($stickComma + 1)))), (substr($function, -length("StickAngle")) eq "StickAngle"));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 3) {
                    return $self->{state}->lastButtonId(java::lang::Object::jd2i($self->number($arg)));
                }
                if ($switch_start <= 4) {
                    {;
                        my $lastComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                        my $firstComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($lastComma) <= length($arg) && ($lastComma) >= 0 ? substr($arg, 0, ($lastComma)) : java::lang::Object::jsubstring($arg, 0, ($lastComma))), ",");
                        return $self->{state}->axisValue(java::lang::Object::jd2i($self->number((($firstComma) <= length($arg) && ($firstComma) >= 0 ? substr($arg, 0, ($firstComma)) : java::lang::Object::jsubstring($arg, 0, ($firstComma))))), $self->text((($firstComma + 1) >= 0 && ($lastComma) <= length($arg) && ($firstComma + 1) <= ($lastComma) ? substr($arg, ($firstComma + 1), ($lastComma) - ($firstComma + 1)) : java::lang::Object::jsubstring($arg, ($firstComma + 1), ($lastComma)))), $self->text((($lastComma + 1) >= 0 && ($lastComma + 1) <= length($arg) ? substr($arg, ($lastComma + 1)) : java::lang::Object::jsubstring($arg, ($lastComma + 1)))));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 5) {
                    return $self->{state}->{dialogs}->number($self->text($arg));
                }
                if ($switch_start <= 6) {
                    {;
                        my $separator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                        if ($separator < 0) {
                            return -1;
                        }
                        my $searched = $self->text((($separator) <= length($arg) && ($separator) >= 0 ? substr($arg, 0, ($separator)) : java::lang::Object::jsubstring($arg, 0, ($separator))));
                        return index($searched, $self->text((($separator + 1) >= 0 && ($separator + 1) <= length($arg) ? substr($arg, ($separator + 1)) : java::lang::Object::jsubstring($arg, ($separator + 1)))));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 7) {
                    return length($self->text($arg));
                }
                if ($switch_start <= 8) {
                    return $self->betweenPositions($arg, 1);
                }
                if ($switch_start <= 9) {
                    return $self->{state}->orientationAlpha();
                }
                if ($switch_start <= 10) {
                    return $self->{state}->orientationBeta();
                }
                if ($switch_start <= 11) {
                    return $self->{state}->orientationGamma();
                }
                if ($switch_start <= 12) {
                    return $self->{state}->{saves}->elapsed(1, $self->{state}->sceneTime());
                }
                if ($switch_start <= 13) {
                    return $self->{state}->{saves}->elapsed(0, $self->{state}->sceneTime());
                }
                if ($switch_start <= 14) {
                    return (($self->number($arg)) * 3.14159265358979 / 180);
                }
                if ($switch_start <= 15) {
                    return (($self->number($arg)) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 16) {
                    return cos($self->number($arg));
                }
                if ($switch_start <= 17) {
                    return 'Math'->signum($self->number($arg));
                }
                if ($switch_start <= 18) {
                    return sin($self->number($arg));
                }
                if ($switch_start <= 19) {
                    $axes = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    return atan2($self->number((($axes) <= length($arg) && ($axes) >= 0 ? substr($arg, 0, ($axes)) : java::lang::Object::jsubstring($arg, 0, ($axes)))), $self->number((($axes + 1) >= 0 && ($axes + 1) <= length($arg) ? substr($arg, ($axes + 1)) : java::lang::Object::jsubstring($arg, ($axes + 1)))));
                }
                if ($switch_start <= 20) {
                    return $self->betweenPositions($arg, 0);
                }
                if ($switch_start <= 21) {
                    {;
                        $self->collect('org::allbinary::game::canvas::GDInstructionOperands'->path($arg), $self->{other});
                        my $horizontal = (substr($function, -length("X")) eq "X");
                        my $min = 2147483647;
                        my $max = (-2147483648);
                        for my $item (@{java::lang::Object::jforeach($self->{other})}) {
                            if (!($item->isDestroyed())) {
                                $min = List::Util::min($min, ($horizontal ? $item->getXP() : $item->getYP()));
                                $max = List::Util::max($max, ($horizontal ? $item->getX2() : $item->getY2()));
                            }
                        }
                        if ($max < $min) {
                            return (($horizontal ? (((($self->{state}->cameraLeft("") + int($self->{util}->SceneWindowWidth() / 2)) & 4294967295) ^ 2147483648) - 2147483648) : (((($self->{state}->cameraTop("") + int($self->{util}->SceneWindowHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648)));
                        }
                        return ($max + $min) / 2.0;
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 22) {
                    $self->collect('org::allbinary::game::canvas::GDInstructionOperands'->path($arg), $self->{other});
                    return ($self->{other}->isEmpty() ? 0 : $self->numericVariable($self->sourceLayer($self->{other})->{gdObject}, ((substr($function, -length("RoomID")) eq "RoomID") ? "__DungeonGenerator.RoomID" : "__DungeonGenerator.Neighbors")));
                }
                if ($switch_start <= 23) {
                    $self->collect('org::allbinary::game::canvas::GDInstructionOperands'->path($arg), $self->{other});
                    return ($self->{other}->isEmpty() ? 0 : $self->numericVariable($self->sourceLayer($self->{other})->{gdObject}, $org::allbinary::game::canvas::GDInstructionOperands::GRID_NEIGHBORS));
                }
                if ($switch_start <= 24) {
                    return $self->countInstances('org::allbinary::game::canvas::GDInstructionOperands'->path($arg), 1);
                }
                if ($switch_start <= 25) {
                    if ((index($arg, "][") >= 0) || (index($arg, "].") >= 0) || (index($arg, ".VariableString(") >= 0) || (index($arg, "[\"") >= 0)) {
                        return $self->numericVariable($self->scope($arg), $self->structurePath($arg));
                    }
                    return $self->number($arg);
                }
                if ($switch_start <= 26) {
                    return $self->numericVariable(do { my $jc = $self->{game}; $jc }, 'org::allbinary::game::canvas::GDInstructionOperands'->path($arg));
                }
                if ($switch_start <= 27) {
                    {;
                        my $argument = (java::lang::Object::jstring($self->{arguments}->getOrDefault('org::allbinary::game::canvas::GDInstructionOperands'->unquote($arg), 0)) =~ s/^\s+|\s+$//gr);
                        return ((length($argument) == 0) ? 0.0 : ($argument + 0));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 28) {
                    return $self->{util}->SceneWindowWidth();
                }
                if ($switch_start <= 29) {
                    return $self->{util}->SceneWindowHeight();
                }
                if ($switch_start <= 30) {
                    $centerX = $self->{util}->SceneWindowWidth() / 2.0;
                    $mouseLayerX = $self->cameraLayer($arg);
                    return $self->{state}->projectedOrigin($mouseLayerX, 1) + $centerX + do { my $jl = ($self->{util}->MouseX() - $centerX); my $jr = $self->{state}->cameraZoom($mouseLayerX); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                }
                if ($switch_start <= 31) {
                    $centerY = $self->{util}->SceneWindowHeight() / 2.0;
                    $mouseLayerY = $self->cameraLayer($arg);
                    return $self->{state}->projectedOrigin($mouseLayerY, 0) + $centerY + do { my $jl = ($self->{util}->MouseY() - $centerY); my $jr = $self->{state}->cameraZoom($mouseLayerY); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                }
                if ($switch_start <= 32) {
                    $divider = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    $lhs = $self->number((($divider) <= length($arg) && ($divider) >= 0 ? substr($arg, 0, ($divider)) : java::lang::Object::jsubstring($arg, 0, ($divider))));
                    $rhs = $self->number((($divider + 1) >= 0 && ($divider + 1) <= length($arg) ? substr($arg, ($divider + 1)) : java::lang::Object::jsubstring($arg, ($divider + 1))));
                    return (("min" eq $function) ? java::lang::Object::jfmin($lhs, $rhs) : java::lang::Object::jfmax($lhs, $rhs));
                }
                if ($switch_start <= 33) {
                    $weight = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    $boundary = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($weight) <= length($arg) && ($weight) >= 0 ? substr($arg, 0, ($weight)) : java::lang::Object::jsubstring($arg, 0, ($weight))), ",");
                    $from = $self->number((($boundary) <= length($arg) && ($boundary) >= 0 ? substr($arg, 0, ($boundary)) : java::lang::Object::jsubstring($arg, 0, ($boundary))));
                    return $from + ($self->number((($boundary + 1) >= 0 && ($weight) <= length($arg) && ($boundary + 1) <= ($weight) ? substr($arg, ($boundary + 1), ($weight) - ($boundary + 1)) : java::lang::Object::jsubstring($arg, ($boundary + 1), ($weight)))) - $from) * $self->number((($weight + 1) >= 0 && ($weight + 1) <= length($arg) ? substr($arg, ($weight + 1)) : java::lang::Object::jsubstring($arg, ($weight + 1))));
                }
                if ($switch_start <= 34) {
                    $last = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    $first = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($last) <= length($arg) && ($last) >= 0 ? substr($arg, 0, ($last)) : java::lang::Object::jsubstring($arg, 0, ($last))), ",");
                    return java::lang::Object::jfmax($self->number((($first + 1) >= 0 && ($last) <= length($arg) && ($first + 1) <= ($last) ? substr($arg, ($first + 1), ($last) - ($first + 1)) : java::lang::Object::jsubstring($arg, ($first + 1), ($last)))), java::lang::Object::jfmin($self->number((($last + 1) >= 0 && ($last + 1) <= length($arg) ? substr($arg, ($last + 1)) : java::lang::Object::jsubstring($arg, ($last + 1)))), $self->number((($first) <= length($arg) && ($first) >= 0 ? substr($arg, 0, ($first)) : java::lang::Object::jsubstring($arg, 0, ($first))))));
                }
                if ($switch_start <= 35) {
                    return $self->{state}->pinchCenter(1, $self->text($arg));
                }
                if ($switch_start <= 36) {
                    return $self->{state}->pinchCenter(0, $self->text($arg));
                }
                if ($switch_start <= 37) {
                    return $self->{state}->startedTouches();
                }
                if ($switch_start <= 38) {
                    return $self->{state}->startedId(java::lang::Object::jd2i($self->number($arg)));
                }
                if ($switch_start <= 39) {
                    $idExpression = $arg;
                    $touchSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($idExpression, ",");
                    while ($touchSeparator >= 0) {
                        $idExpression = (($touchSeparator) <= length($idExpression) && ($touchSeparator) >= 0 ? substr($idExpression, 0, ($touchSeparator)) : java::lang::Object::jsubstring($idExpression, 0, ($touchSeparator)));
                        $touchSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($idExpression, ",");
                    }
                    $touchId = java::lang::Object::jd2i($self->number($idExpression));
                    return $self->{state}->touchCoordinate($touchId, ("TouchX" eq $function));
                }
                if ($switch_start <= 40) {
                    try {
                        return ($self->text($arg) + 0);
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception->isa('java::lang::NumberFormatException')) { my $invalid = $jexception;
                        return 0.0;
                        } else { die $jexception; }
            }
                    # Java falls through to the next case
                }
                if ($switch_start <= 41) {
                    return sqrt($self->number($arg));
                }
                if ($switch_start <= 42) {
                    $moduloComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    $divisor = $self->number((($moduloComma + 1) >= 0 && ($moduloComma + 1) <= length($arg) ? substr($arg, ($moduloComma + 1)) : java::lang::Object::jsubstring($arg, ($moduloComma + 1))));
                    return ($divisor == 0.0 ? 0 : java::lang::Object::jdrem($self->number((($moduloComma) <= length($arg) && ($moduloComma) >= 0 ? substr($arg, 0, ($moduloComma)) : java::lang::Object::jsubstring($arg, 0, ($moduloComma)))), $divisor));
                }
                if ($switch_start <= 43) {
                    $powerComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    return (($self->number((($powerComma) <= length($arg) && ($powerComma) >= 0 ? substr($arg, 0, ($powerComma)) : java::lang::Object::jsubstring($arg, 0, ($powerComma))))) ** ($self->number((($powerComma + 1) >= 0 && ($powerComma + 1) <= length($arg) ? substr($arg, ($powerComma + 1)) : java::lang::Object::jsubstring($arg, ($powerComma + 1))))));
                }
                if ($switch_start <= 44) {
                    return POSIX::floor($self->number($arg));
                }
                if ($switch_start <= 45) {
                    $pixelComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    $px = java::lang::Object::jd2i($self->number((($pixelComma) <= length($arg) && ($pixelComma) >= 0 ? substr($arg, 0, ($pixelComma)) : java::lang::Object::jsubstring($arg, 0, ($pixelComma)))));
                    $py = java::lang::Object::jd2i($self->number((($pixelComma + 1) >= 0 && ($pixelComma + 1) <= length($arg) ? substr($arg, ($pixelComma + 1)) : java::lang::Object::jsubstring($arg, ($pixelComma + 1)))));
                    return $self->{state}->channel($function, $px, $py);
                }
                if ($switch_start <= 46) {
                    $roundSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    $precision = ((10) ** ($self->number((($roundSeparator + 1) >= 0 && ($roundSeparator + 1) <= length($arg) ? substr($arg, ($roundSeparator + 1)) : java::lang::Object::jsubstring($arg, ($roundSeparator + 1))))));
                    return do { my $jl = POSIX::floor($self->number((($roundSeparator) <= length($arg) && ($roundSeparator) >= 0 ? substr($arg, 0, ($roundSeparator)) : java::lang::Object::jsubstring($arg, 0, ($roundSeparator)))) * $precision + 0.5); my $jr = $precision; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                }
                if ($switch_start <= 47) {
                    return POSIX::floor($self->number($arg) + 0.5);
                }
                if ($switch_start <= 48) {
                    return POSIX::ceil($self->number($arg));
                }
                if ($switch_start <= 49) {
                    return $self->groupCenter($arg, (substr($function, -length("X")) eq "X"));
                }
                if ($switch_start <= 50) {
                    return 'org::allbinary::game::canvas::GDInstructionOperands'->cardNumber($self->number($arg), join("", split(quotemeta("this.gdUtil."), do { my $js = $function; my $jsb = rindex($function, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) }, -1)));
                }
                if ($switch_start <= 51) {
                    return $org::allbinary::game::canvas::GDInstructionOperands::RANKS_PER_SUIT * $org::allbinary::game::canvas::GDInstructionOperands::SUITS;
                }
                if ($switch_start <= 52) {
                    {;
                        my $edgeSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                        if ($edgeSeparator < 0) {
                            return 0.0;
                        }
                        $self->rectangleObjects(((($edgeSeparator) <= length($arg) && ($edgeSeparator) >= 0 ? substr($arg, 0, ($edgeSeparator)) : java::lang::Object::jsubstring($arg, 0, ($edgeSeparator))) =~ s/^\s+|\s+$//gr));
                        if ($self->{other}->isEmpty()) {
                            return 0.0;
                        }
                        my $center = $self->sourceLayer($self->{other});
                        $self->rectangleObjects(((($edgeSeparator + 1) >= 0 && ($edgeSeparator + 1) <= length($arg) ? substr($arg, ($edgeSeparator + 1)) : java::lang::Object::jsubstring($arg, ($edgeSeparator + 1))) =~ s/^\s+|\s+$//gr));
                        if ($self->{other}->isEmpty()) {
                            return 0.0;
                        }
                        return 'org::allbinary::game::canvas::GDInstructionOperands'->distanceToClosestEdge($center, $self->sourceLayer($self->{other}));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 53) {
                    return $org::allbinary::game::canvas::GDInstructionOperands::RANKS_PER_SUIT - 1;
                }
                if ($switch_start <= 54) {
                    return $self->{state}->{curves}->endpoint($self->text($arg), (substr($function, -length("X")) eq "X"));
                }
                if ($switch_start <= 55) {
                    {;
                        my $splitAt = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                        if ($splitAt < 0) {
                            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Expected angle and distance");
                        }
                        my $radians = (($self->number((($splitAt) <= length($arg) && ($splitAt) >= 0 ? substr($arg, 0, ($splitAt)) : java::lang::Object::jsubstring($arg, 0, ($splitAt))))) * 3.14159265358979 / 180);
                        my $distance = $self->number((($splitAt + 1) >= 0 && ($splitAt + 1) <= length($arg) ? substr($arg, ($splitAt + 1)) : java::lang::Object::jsubstring($arg, ($splitAt + 1))));
                        return $distance * (((index($function, "X") == 0) ? cos($radians) : sin($radians)));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 56) {
                    return 'org::allbinary::game::canvas::GDInstructionOperands'->parseChoice($self->choose($arg));
                }
                if ($switch_start <= 57) {
                    $stepSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    $limitSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($stepSeparator) <= length($arg) && ($stepSeparator) >= 0 ? substr($arg, 0, ($stepSeparator)) : java::lang::Object::jsubstring($arg, 0, ($stepSeparator))), ",");
                    return $self->{util}->RandomWithStep_jsig_INT_INT_INT(java::lang::Object::jd2i($self->number((($limitSeparator) <= length($arg) && ($limitSeparator) >= 0 ? substr($arg, 0, ($limitSeparator)) : java::lang::Object::jsubstring($arg, 0, ($limitSeparator))))), java::lang::Object::jd2i($self->number((($limitSeparator + 1) >= 0 && ($stepSeparator) <= length($arg) && ($limitSeparator + 1) <= ($stepSeparator) ? substr($arg, ($limitSeparator + 1), ($stepSeparator) - ($limitSeparator + 1)) : java::lang::Object::jsubstring($arg, ($limitSeparator + 1), ($stepSeparator))))), java::lang::Object::jd2i($self->number((($stepSeparator + 1) >= 0 && ($stepSeparator + 1) <= length($arg) ? substr($arg, ($stepSeparator + 1)) : java::lang::Object::jsubstring($arg, ($stepSeparator + 1))))));
                }
                if ($switch_start <= 58) {
                    return $self->{state}->{noise}->seed();
                }
                if ($switch_start <= 59) {
                    {;
                        my $noiseSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                        return $self->{state}->noise2d("", $self->number((($noiseSeparator) <= length($arg) && ($noiseSeparator) >= 0 ? substr($arg, 0, ($noiseSeparator)) : java::lang::Object::jsubstring($arg, 0, ($noiseSeparator)))), $self->number((($noiseSeparator + 1) >= 0 && ($noiseSeparator + 1) <= length($arg) ? substr($arg, ($noiseSeparator + 1)) : java::lang::Object::jsubstring($arg, ($noiseSeparator + 1)))));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 60) {
                    {;
                        my $noiseSecondComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                        my $noiseFirstComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($noiseSecondComma) <= length($arg) && ($noiseSecondComma) >= 0 ? substr($arg, 0, ($noiseSecondComma)) : java::lang::Object::jsubstring($arg, 0, ($noiseSecondComma))), ",");
                        my $generator = $self->text((($noiseFirstComma) <= length($arg) && ($noiseFirstComma) >= 0 ? substr($arg, 0, ($noiseFirstComma)) : java::lang::Object::jsubstring($arg, 0, ($noiseFirstComma))));
                        return $self->{state}->noise2d($generator, $self->number((($noiseFirstComma + 1) >= 0 && ($noiseSecondComma) <= length($arg) && ($noiseFirstComma + 1) <= ($noiseSecondComma) ? substr($arg, ($noiseFirstComma + 1), ($noiseSecondComma) - ($noiseFirstComma + 1)) : java::lang::Object::jsubstring($arg, ($noiseFirstComma + 1), ($noiseSecondComma)))), $self->number((($noiseSecondComma + 1) >= 0 && ($noiseSecondComma + 1) <= length($arg) ? substr($arg, ($noiseSecondComma + 1)) : java::lang::Object::jsubstring($arg, ($noiseSecondComma + 1)))));
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 61) {
                    {;
                        my $numbers = [(0.0) x (5)];
                        my $end = length($arg);
                        for (my $index = 4; $index >= 0; $index--) {
                            my $start = 'org::allbinary::game::canvas::GDInstructionOperands'->operator((($end) <= length($arg) && ($end) >= 0 ? substr($arg, 0, ($end)) : java::lang::Object::jsubstring($arg, 0, ($end))), ",");
                            $numbers->[$index] = $self->number((($start + 1) >= 0 && ($end) <= length($arg) && ($start + 1) <= ($end) ? substr($arg, ($start + 1), ($end) - ($start + 1)) : java::lang::Object::jsubstring($arg, ($start + 1), ($end))));
                            $end = $start;
                        }
                        if ($numbers->[2] == $numbers->[1]) {
                            return $numbers->[3];
                        }
                        return $numbers->[3] + do { my $jl = ($numbers->[0] - $numbers->[1]) * ($numbers->[4] - $numbers->[3]); my $jr = ($numbers->[2] - $numbers->[1]); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 62) {
                    return $self->{util}->RandomFloat($self->number($arg));
                }
                if ($switch_start <= 63) {
                    $floatComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    return $self->{util}->RandomFloatInRange_jsig_DOUBLE_DOUBLE($self->number((($floatComma) <= length($arg) && ($floatComma) >= 0 ? substr($arg, 0, ($floatComma)) : java::lang::Object::jsubstring($arg, 0, ($floatComma)))), $self->number((($floatComma + 1) >= 0 && ($floatComma + 1) <= length($arg) ? substr($arg, ($floatComma + 1)) : java::lang::Object::jsubstring($arg, ($floatComma + 1)))));
                }
                if ($switch_start <= 64) {
                    $comma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    return $self->{util}->RandomInRange(java::lang::Object::jd2i($self->number((($comma) <= length($arg) && ($comma) >= 0 ? substr($arg, 0, ($comma)) : java::lang::Object::jsubstring($arg, 0, ($comma))))), java::lang::Object::jd2i($self->number((($comma + 1) >= 0 && ($comma + 1) <= length($arg) ? substr($arg, ($comma + 1)) : java::lang::Object::jsubstring($arg, ($comma + 1))))));
                }
                if ($switch_start <= 65) {
                    return $self->{util}->Random_jsig_INT(java::lang::Object::jd2i($self->number($arg)));
                }
                if ($switch_start <= 66) {
                    return $self->{state}->{dialogue}->optionCount();
                }
                if ($switch_start <= 67) {
                    $angleSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    return 'Math'->IEEEremainder($self->number((($angleSeparator) <= length($arg) && ($angleSeparator) >= 0 ? substr($arg, 0, ($angleSeparator)) : java::lang::Object::jsubstring($arg, 0, ($angleSeparator)))) - $self->number((($angleSeparator + 1) >= 0 && ($angleSeparator + 1) <= length($arg) ? substr($arg, ($angleSeparator + 1)) : java::lang::Object::jsubstring($arg, ($angleSeparator + 1)))), 360.0);
                }
                if ($switch_start <= 68) {
                    return exp($self->number($arg));
                }
                if ($switch_start <= 69) {
                    return abs($self->number($arg));
                }
                if ($switch_start <= 70) {
                    $self->{state}->{relativePointer}->hover($self->{util}->MouseX(), $self->{util}->MouseY());
                    return ((substr($function, -length("MovementX")) eq "MovementX") ? $self->{state}->{relativePointer}->{dx} : $self->{state}->{relativePointer}->{dy});
                }
                if ($switch_start <= 71) {
                    return $self->{state}->{relativePointer}->{touchSpeed};
                }
                if ($switch_start <= 72) {
                    return $self->{state}->touchCoordinate(java::lang::Object::jd2i($self->number($arg)), (substr($function, -length("TouchX")) eq "TouchX"));
                }
                if ($switch_start <= 73) {
                    $axis = $self->text($arg);
                    if (("X" eq ($axis // "\x{110000}"))) {
                        return -'Math'->IEEEremainder($self->{state}->{cameraPitch}, 360);
                    }
                    if (("Y" eq ($axis // "\x{110000}"))) {
                        return 'Math'->IEEEremainder($self->{state}->{cameraYaw}, 360);
                    }
                    die java::lang::Throwable::jnew('java::lang::UnsupportedOperationException', "Camera axis " . ($axis // 'null'));
                }
                if ($switch_start <= 74) {
                    return $self->{state}->timerSeconds($self->text($arg));
                }
                if ($switch_start <= 75) {
                    return $self->{state}->{intersectionX};
                }
                if ($switch_start <= 76) {
                    return $self->{state}->{intersectionY};
                }
                if ($switch_start <= 77) {
                    return do { java::lang::Object::jload('org::allbinary::game::canvas::GDRecolorizer'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Hsl'} // java::lang::Object::jload('org::allbinary::game::canvas::Hsl'))->new(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->tintColor($self->text($arg))) }->{hue} * 360.0;
                }
                if ($switch_start <= 78) {
                    return do { java::lang::Object::jload('org::allbinary::game::canvas::GDRecolorizer'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Hsl'} // java::lang::Object::jload('org::allbinary::game::canvas::Hsl'))->new(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->tintColor($self->text($arg))) }->{saturation} * 100.0;
                }
                if ($switch_start <= 79) {
                    return do { java::lang::Object::jload('org::allbinary::game::canvas::GDRecolorizer'); ($java::lang::Object::jloaded{'org::allbinary::game::canvas::Hsl'} // java::lang::Object::jload('org::allbinary::game::canvas::Hsl'))->new(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->tintColor($self->text($arg))) }->{lightness} * 100.0;
                }
                if ($switch_start <= 80) {
                    $self->collect(($arg =~ s/^\s+|\s+$//gr), $self->{other});
                    if ($self->{other}->isEmpty()) {
                        return 0.0;
                    }
                    return $self->numericVariable($self->sourceLayer($self->{other})->{gdObject}, ($org::allbinary::game::canvas::GDLinkedGrid::DISTANCE // java::lang::Object::jstatic('org::allbinary::game::canvas::GDLinkedGrid', 'DISTANCE')));
                }
                if ($switch_start <= 81) {
                    return $self->{state}->frameRate();
                }
                if ($switch_start <= 82) {
                    return $self->{util}->TimeDelta();
                }
                if ($switch_start <= 83) {
                    {;
                        my $volumeChannel = ((("SoundChannelVolume" eq $function) ? $self->{game}->{soundChannels} : $self->{game}->{musicChannels}))->get(java::lang::Object::jd2i($self->number($arg)));
                        return (!defined($volumeChannel) ? 0 : $volumeChannel->{volume} + $volumeChannel->{volumeFraction});
                    }
                    # Java falls through to the next case
                }
                if ($switch_start <= 84) {
                    $music = $self->{game}->{musicChannels}->get(java::lang::Object::jd2i($self->number($arg)));
                    return (!defined($music) ? 0 : $music->{player}->getMediaTime() / 1000000.0);
                }
                if ($switch_start <= 85) {
                    return $self->{state}->sceneTime() * 0.001;
                }
                if ($switch_start <= 86) {
                    return $self->{state}->{timeScale};
                }
                if ($switch_start <= 87) {
                    return $self->{state}->{layerTimeScale}->getOrDefault($self->text($arg), 1.0);
                }
                if ($switch_start <= 88) {
                    return $self->{util}->Time($self->text($arg));
                }
                if ($switch_start <= 89) {
                    return $self->{state}->cameraZoom($self->cameraLayer($arg));
                }
                if ($switch_start <= 90) {
                    return $self->{state}->cameraLeft($self->cameraLayer($arg)) + $self->{util}->SceneWindowWidth() / 2.0;
                }
                if ($switch_start <= 91) {
                    return $self->{state}->cameraTop($self->cameraLayer($arg)) + $self->{util}->SceneWindowHeight() / 2.0;
                }
                if ($switch_start <= 92) {
                    return $self->{state}->{cameraAngles}->getOrDefault($self->cameraLayer($arg), 0.0);
                }
                if ($switch_start <= 93) {
                    return $self->{state}->cameraLeft($self->cameraLayer($arg));
                }
                if ($switch_start <= 94) {
                    return $self->{state}->cameraTop($self->cameraLayer($arg));
                }
                if ($switch_start <= 95) {
                    return (((($self->{state}->cameraLeft($self->cameraLayer($arg)) + $self->{util}->SceneWindowWidth()) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($switch_start <= 96) {
                    return (((($self->{state}->cameraTop($self->cameraLayer($arg)) + $self->{util}->SceneWindowHeight()) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($switch_start <= 97) {
                    $splitAt = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    if ($splitAt < 0) {
                        return -1;
                    }
                    $sourceName = 'org::allbinary::game::canvas::GDInstructionOperands'->path(((($splitAt) <= length($arg) && ($splitAt) >= 0 ? substr($arg, 0, ($splitAt)) : java::lang::Object::jsubstring($arg, 0, ($splitAt))) =~ s/^\s+|\s+$//gr));
                    $items = $self->{variables}->get($self->scope($sourceName), $sourceName);
                    if (!(ref($items)->isArray())) {
                        return -1;
                    }
                    $sought = $self->number((($splitAt + 1) >= 0 && ($splitAt + 1) <= length($arg) ? substr($arg, ($splitAt + 1)) : java::lang::Object::jsubstring($arg, ($splitAt + 1))));
                    for (my $at = 0; $at < 'java::lang::reflect::Array'->getLength($items); $at++) {
                        my $item = 'java::lang::reflect::Array'->get($items, $at);
                        if ((defined($item) && !ref($item) && Scalar::Util::looks_like_number($item)) && (($item) // java::lang::Object::jnpe()) == $sought) {
                            return $at;
                        }
                    }
                    return -1;
                }
                if ($switch_start <= 98) {
                    $separator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                    if ($separator < 0) {
                        return 0.0;
                    }
                    $inventoryName = $self->text((($separator) <= length($arg) && ($separator) >= 0 ? substr($arg, 0, ($separator)) : java::lang::Object::jsubstring($arg, 0, ($separator))));
                    $itemName = $self->text((($separator + 1) >= 0 && ($separator + 1) <= length($arg) ? substr($arg, ($separator + 1)) : java::lang::Object::jsubstring($arg, ($separator + 1))));
                    if ((length($itemName) == 0)) {
                        return 0.0;
                    }
                    return $self->numericVariable($self->{scene}, "Inventories." . ($inventoryName // 'null') . "." . ($itemName // 'null') . ((((substr($function, -length("ItemCapacity")) eq "ItemCapacity") ? ".Capacity" : ".Count")) // 'null'));
                }
                if ($switch_start <= 99) {
                    return $self->countInstances('org::allbinary::game::canvas::GDInstructionOperands'->path($arg), 0);
                }
                if ($switch_start <= 100) {
                    return $self->countInstances('org::allbinary::game::canvas::GDInstructionOperands'->path($arg), 1);
                }
                if ($switch_start <= 101) {
                    return $self->{variables}->count($self->scope($arg), ((index($arg, "][") >= 0) ? $self->structurePath($arg) : 'org::allbinary::game::canvas::GDInstructionOperands'->path($arg)));
                }
                if ($switch_start <= 102) {
                    return $self->{variables}->count(do { my $jc = $self->{game}; $jc }, 'org::allbinary::game::canvas::GDInstructionOperands'->path($arg));
                }
                if ($switch_start <= 103) {
                    $dot = index($function, ".");
                    if ($dot > 0) {
                        my $name = (($dot) <= length($function) && ($dot) >= 0 ? substr($function, 0, ($dot)) : java::lang::Object::jsubstring($function, 0, ($dot)));
                        my $method = (($dot + 1) >= 0 && ($dot + 1) <= length($function) ? substr($function, ($dot + 1)) : java::lang::Object::jsubstring($function, ($dot + 1)));
                        my $layer = undef;
                        if ((0 + $self->{selected}) < $self->{selection}->size() && ($name eq ($self->{selection}->get($self->{selected})->{gdObject}->{name} // "\x{110000}"))) {
                            $layer = $self->{selection}->get($self->{selected});
                        } else {
                            $self->collect($name, $self->{other});
                            if ($self->{other}->isEmpty()) {
                                return 0.0;
                            }
                            $layer = $self->sourceLayer($self->{other});
                        }
                        my $behaviorSeparator = index($method, "::");
                        if (!java::lang::Object::jsame($layer->{dialogueBox}, ($org::allbinary::game::canvas::GDDialogueBox::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDDialogueBox', 'EMPTY')))
            ) {
                            if (($method eq "LineCount")) {
                                return $layer->{dialogueBox}->lineCount();
                            }
                            if (($method eq "CurrentLineIndex")) {
                                return $layer->{dialogueBox}->lineIndex();
                            }
                        }
                        if (!java::lang::Object::jsame($layer->{weaponHud}, ($org::allbinary::game::canvas::GDWeaponHud::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDWeaponHud', 'EMPTY')))
             && ($method eq "ActiveSlot")) {
                            return $layer->{weaponHud}->selected();
                        }
                        if ((index($method, "FireBullet::") == 0)) {
                            my $stat = 'org::allbinary::game::canvas::GDInstructionOperands'->term(((length("FireBullet::")) >= 0 && (length("FireBullet::")) <= length($method) ? substr($method, (length("FireBullet::"))) : java::lang::Object::jsubstring($method, (length("FireBullet::")))));
                            if (($stat eq "ReloadTimeLeft")) {
                                return java::lang::Object::jfmax(0, $self->numericVariable($layer->{gdObject}, "__behavior.FireBullet.ReloadDuration") - $self->{state}->readObjectTimer($layer, "__FireBullet.ReloadingTimer"));
                            }
                            if (($stat eq "ShotsPerReload") || ($stat eq "ShotsBeforeNextReload") || ($stat eq "AmmoQuantity") || ($stat eq "ReloadDuration")) {
                                return $self->numericVariable($layer->{gdObject}, "__behavior.FireBullet." . ($stat // 'null'));
                            }
                        }
                        if (!java::lang::Object::jsame($layer->{upgradePicker}, ($org::allbinary::game::canvas::GDUpgradePicker::EMPTY // java::lang::Object::jstatic('org::allbinary::game::canvas::GDUpgradePicker', 'EMPTY')))
            ) {
                            if (($method eq "RerollCount") || ($method eq "this.gdUtil.RerollCount")) {
                                return $layer->{upgradePicker}->{rerolls};
                            }
                            if (($method eq "CardCount") || ($method eq "this.gdUtil.CardCount")) {
                                return $layer->{upgradePicker}->count();
                            }
                        }
                        if ((index($method, "PlayingCard::") == 0)) {
                            return $self->behaviorValue($layer, $function, $arg);
                        }
                        if ($behaviorSeparator > 0 && (substr($method, -length("Id")) eq "Id") && (length($arg) == 0)) {
                            my $behavior = (($behaviorSeparator + 2) <= length($method) && ($behaviorSeparator + 2) >= 0 ? substr($method, 0, ($behaviorSeparator + 2)) : java::lang::Object::jsubstring($method, 0, ($behaviorSeparator + 2)));
                            my $property = 'org::allbinary::game::canvas::GDInstructionOperands'->term((($behaviorSeparator + 2) >= 0 && ($behaviorSeparator + 2) <= length($method) ? substr($method, ($behaviorSeparator + 2)) : java::lang::Object::jsubstring($method, ($behaviorSeparator + 2))));
                            return $self->numericVariable($layer->{gdObject}, ($behavior // 'null') . ($property // 'null'));
                        }
                        if (($method eq "TweenBehavior::Progress") || ($method eq "TweenBehavior::this.gdUtil.Progress")) {
                            return $self->{state}->{tweens}->progress($layer, $self->text($arg), $self->{state}->sceneTime());
                        }
                        if (("JoystickAngle" eq $method) || ("JoystickForce" eq $method) || ("StickAngle" eq $method)) {
                            return $self->{state}->joystick($layer, !(("JoystickForce" eq $method)));
                        }
                        if (("StickForce" eq $method) && (Scalar::Util::blessed($layer->{gdObject}) && $layer->{gdObject}->isa('org::allbinary::game::layer::SoftJoystickInterface'))) {
                            return $self->{state}->joystick($layer, 0);
                        }
                        if (($method eq "PlatformerObject::MaxSpeed") || ($method eq "PlatformerObject::this.gdUtil.MaxSpeed")) {
                            return $self->{state}->{platforms}->maximumSpeed($layer);
                        }
                        if ((index($method, "PlatformerObject::") == 0)) {
                            my $setting = join("", split(quotemeta("this.gdUtil."), (($behaviorSeparator + 2) >= 0 && ($behaviorSeparator + 2) <= length($method) ? substr($method, ($behaviorSeparator + 2)) : java::lang::Object::jsubstring($method, ($behaviorSeparator + 2))), -1));
                            for my $switch_value ($setting) {
                                my $switch_start = 4;
                                    $switch_start = 0 if $switch_value eq "Gravity";
                                    $switch_start = 1 if $switch_value eq "MaxFallingSpeed";
                                    $switch_start = 2 if $switch_value eq "JumpSustainTime";
                                    $switch_start = 3 if $switch_value eq "JumpSpeed";
                                if ($switch_start <= 0) {
                                    return $self->{state}->{platforms}->gravity($layer);
                                }
                                if ($switch_start <= 1) {
                                    return $self->{state}->{platforms}->maxFall($layer);
                                }
                                if ($switch_start <= 2) {
                                    return $self->{state}->{platforms}->sustain($layer);
                                }
                                if ($switch_start <= 3) {
                                    return $self->{state}->{platforms}->jumpSpeed($layer);
                                }
                            }
                        }
                        if ((index($method, "PlatformerEvaluator::") == 0)) {
                            my $measurement = join("", split(quotemeta("this.gdUtil."), (($behaviorSeparator + 2) >= 0 && ($behaviorSeparator + 2) <= length($method) ? substr($method, ($behaviorSeparator + 2)) : java::lang::Object::jsubstring($method, ($behaviorSeparator + 2))), -1));
                            my $jumpSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                            if (($measurement eq "JumpPeakY") || ($measurement eq "JumpPeakTime")) {
                                return $self->{state}->{platforms}->evaluateJump($layer, $measurement, 0, $self->number($arg));
                            }
                            if ($jumpSeparator >= 0 && (($measurement eq "JumpY") || ($measurement eq "JumpUpTime") || ($measurement eq "JumpDownTime"))) {
                                return $self->{state}->{platforms}->evaluateJump($layer, $measurement, $self->number((($jumpSeparator) <= length($arg) && ($jumpSeparator) >= 0 ? substr($arg, 0, ($jumpSeparator)) : java::lang::Object::jsubstring($arg, 0, ($jumpSeparator)))), $self->number((($jumpSeparator + 1) >= 0 && ($jumpSeparator + 1) <= length($arg) ? substr($arg, ($jumpSeparator + 1)) : java::lang::Object::jsubstring($arg, ($jumpSeparator + 1)))));
                            }
                        }
                        if ((substr($method, -length("::CurrentSpeed")) eq "::CurrentSpeed") || (substr($method, -length("::this.gdUtil.CurrentSpeed")) eq "::this.gdUtil.CurrentSpeed")) {
                            return $self->{state}->{platforms}->horizontalSpeed($layer);
                        }
                        if ((index($method, "Physics2::") == 0) || (index($method, "Physics2Behavior::") == 0)) {
                            my $property = join("", split(quotemeta("this.gdUtil."), do { my $js = $method; my $jsb = index($method, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) }, -1));
                            if (($property eq "TimeScale")) {
                                return $self->{state}->physics()->timeScale();
                            }
                            if ((index($property, "Joint") >= 0) && !(($property eq "JointReactionForce"))) {
                                return $self->{state}->physics()->jointValue($property, java::lang::Object::jd2i($self->number($arg)));
                            }
                            if (($property eq "Mass")) {
                                return $self->{state}->physics()->mass($layer);
                            }
                            if (($property eq "MassCenterX")) {
                                return $self->{state}->physics()->massCenter($layer, 1);
                            }
                            if (($property eq "MassCenterY")) {
                                return $self->{state}->physics()->massCenter($layer, 0);
                            }
                            if (($property eq "LinearVelocityAngle")) {
                                if (!($self->{state}->physics()->ready())) {
                                    return 0.0;
                                }
                                return ((atan2($self->{state}->physics()->velocity($layer, 0), $self->{state}->physics()->velocity($layer, 1))) * 180 / 3.14159265358979);
                            }
                            if (($property eq "LinearVelocity") || ($property eq "LinearVelocityLength")) {
                                if (!($self->{state}->physics()->ready())) {
                                    return 0.0;
                                }
                                return 'Math'->hypot($self->{state}->physics()->velocity($layer, 1), $self->{state}->physics()->velocity($layer, 0));
                            }
                            if (($property eq "LinearVelocityX") || ($property eq "LinearVelocityY")) {
                                if ($self->{state}->physics()->ready()) {
                                    return $self->{state}->physics()->velocity($layer, (substr($property, -length("X")) eq "X"));
                                }
                            }
                        }
                        if ((substr($method, -length("::JointReactionForce")) eq "::JointReactionForce") || (substr($method, -length("::this.gdUtil.JointReactionForce")) eq "::this.gdUtil.JointReactionForce")) {
                            return $self->{state}->physics()->reactionForce(java::lang::Object::jd2i($self->number($arg)));
                        }
                        if ((index($method, "RectangleMovement::") == 0)) {
                            return $layer->{rectanglePath}->value(join("", split(quotemeta("this.gdUtil."), do { my $js = $method; my $jsb = rindex($method, ":") + 1; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) }, -1)));
                        }
                        if ((index($method, "SpeedPathMovement::") == 0) && (substr($method, -length("MovementAngle")) eq "MovementAngle")) {
                            return $self->{state}->{curves}->angle($layer);
                        }
                        if ((index($method, "SpeedPathMovement::") == 0) && (substr($method, -length("Speed")) eq "Speed")) {
                            return $self->{state}->{curves}->speed($layer);
                        }
                        if (("TopDownMovement::Angle" eq $method) || ("TopDownMovement::this.gdUtil.Angle" eq $method)) {
                            return $self->{state}->{topDown}->angle($layer);
                        }
                        if (($method eq "Territory::Completion") || ($method eq "Territory::this.gdUtil.Completion")) {
                            return $layer->{field}->completion();
                        }
                        if ((index($method, "MarchingSquaresBehavior::") == 0)) {
                            my $fieldMethod = 'org::allbinary::game::canvas::GDInstructionOperands'->term(do { my $js = $method; my $jsb = index($method, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) });
                            if (("CellWidth" eq ($fieldMethod // "\x{110000}"))) {
                                return $layer->{field}->cellWidth();
                            }
                            if (("CellHeight" eq ($fieldMethod // "\x{110000}"))) {
                                return $layer->{field}->cellHeight();
                            }
                            if (("ContourThreshold" eq ($fieldMethod // "\x{110000}"))) {
                                return $layer->{field}->threshold();
                            }
                            if (("DimensionX" eq ($fieldMethod // "\x{110000}"))) {
                                return $layer->{field}->columns();
                            }
                            if (("DimensionY" eq ($fieldMethod // "\x{110000}"))) {
                                return $layer->{field}->rows();
                            }
                            if (("AreaLeft" eq ($fieldMethod // "\x{110000}")) || ("AreaTop" eq ($fieldMethod // "\x{110000}"))) {
                                return 0.0;
                            }
                            if (("AreaRight" eq ($fieldMethod // "\x{110000}"))) {
                                return $layer->{field}->width();
                            }
                            if (("AreaBottom" eq ($fieldMethod // "\x{110000}"))) {
                                return $layer->{field}->height();
                            }
                            if (("NormalX" eq ($fieldMethod // "\x{110000}")) || ("NormalY" eq ($fieldMethod // "\x{110000}")) || ("NormalZ" eq ($fieldMethod // "\x{110000}"))) {
                                my $normalSeparator = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                                return $layer->{field}->normal($self->number((($normalSeparator) <= length($arg) && ($normalSeparator) >= 0 ? substr($arg, 0, ($normalSeparator)) : java::lang::Object::jsubstring($arg, 0, ($normalSeparator)))), $self->number((($normalSeparator + 1) >= 0 && ($normalSeparator + 1) <= length($arg) ? substr($arg, ($normalSeparator + 1)) : java::lang::Object::jsubstring($arg, ($normalSeparator + 1)))), ((((ord((6 < length($fieldMethod) ? substr($fieldMethod, 6, 1) : java::lang::Object::jsioobe(6, $fieldMethod))) - ord("X")) & 4294967295) ^ 2147483648) - 2147483648));
                            }
                            if (("FieldValue" eq ($fieldMethod // "\x{110000}"))) {
                                my $pointComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                                return $layer->{field}->valueAt($self->number((($pointComma) <= length($arg) && ($pointComma) >= 0 ? substr($arg, 0, ($pointComma)) : java::lang::Object::jsubstring($arg, 0, ($pointComma)))), $self->number((($pointComma + 1) >= 0 && ($pointComma + 1) <= length($arg) ? substr($arg, ($pointComma + 1)) : java::lang::Object::jsubstring($arg, ($pointComma + 1)))));
                            }
                        }
                        if ((index($method, "::") >= 0) && !((index($method, "DraggableSliderControl::") == 0)) && !((index($method, "Physics2::this.gdUtil.LinearVelocity") == 0))) {
                            return $self->behaviorValue($layer, $function, $arg);
                        }
                        if (($method eq "Charges") || ($method eq "this.gdUtil.Charges")) {
                            return $layer->{abilities}->charges($self->text($arg));
                        }
                        if (($method eq "ForceLength")) {
                            return $self->{state}->{eventForces}->speed($layer);
                        }
                        if (($method eq "ForceX") || ($method eq "ForceY")) {
                            return $self->{state}->{eventForces}->component($layer, ($method eq "ForceX"), $self->{state}->frameIndex());
                        }
                        if (($method eq "ForceAngle")) {
                            return $self->{state}->{eventForces}->angle($layer);
                        }
                        if (($method eq "ObjectTimerElapsedTime")) {
                            return $self->{state}->readObjectTimer($layer, $self->text($arg));
                        }
                        if (($method eq "AngleToObject")) {
                            $self->collect(($arg =~ s/^\s+|\s+$//gr), $self->{other});
                            if ($self->{other}->isEmpty()) {
                                return 0.0;
                            }
                            my $center = $self->sourceLayer($self->{other})->{gdObject};
                            return ((atan2($center->CenterY() - $layer->{gdObject}->CenterY(), $center->CenterX() - $layer->{gdObject}->CenterX())) * 180 / 3.14159265358979);
                        }
                        if (($method eq "AngleToPosition")) {
                            my $angleSeparatorForPoint = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                            return ((atan2($self->number((($angleSeparatorForPoint + 1) >= 0 && ($angleSeparatorForPoint + 1) <= length($arg) ? substr($arg, ($angleSeparatorForPoint + 1)) : java::lang::Object::jsubstring($arg, ($angleSeparatorForPoint + 1)))) - $layer->{gdObject}->CenterY(), $self->number((($angleSeparatorForPoint) <= length($arg) && ($angleSeparatorForPoint) >= 0 ? substr($arg, 0, ($angleSeparatorForPoint)) : java::lang::Object::jsubstring($arg, 0, ($angleSeparatorForPoint)))) - $layer->{gdObject}->CenterX())) * 180 / 3.14159265358979);
                        }
                        if (($method eq "VariableChildCount")) {
                            return $self->{variables}->count(do { my $jc = $layer->{gdObject}; $jc }, 'org::allbinary::game::canvas::GDInstructionOperands'->path($arg));
                        }
                        if (($method eq "Sprite")) {
                            return $layer->getIndexedAnimationInterface()->getFrame();
                        }
                        if (($method eq "XOffset")) {
                            return $layer->{textureOffsetX};
                        }
                        if (($method eq "YOffset")) {
                            return $layer->{textureOffsetY};
                        }
                        if (($method eq "ClaimedReward")) {
                            return $self->numericVariable($layer->{gdObject}, "ClaimedAmount");
                        }
                        if (($method eq "ActiveSlot")) {
                            return $self->numericVariable($layer->{gdObject}, "ActiveSlotNum");
                        }
                        if (($method eq "Variable")) {
                            return $self->numericVariable($layer->{gdObject}, $arg);
                        }
                        if (("Physics2::this.gdUtil.LinearVelocityX" eq $method)) {
                            return $layer->isMovingX();
                        }
                        if (("Physics2::this.gdUtil.LinearVelocityY" eq $method)) {
                            return $layer->isMovingY();
                        }
                        if (("DistanceToPosition" eq $method)) {
                            my $distanceComma = 'org::allbinary::game::canvas::GDInstructionOperands'->operator($arg, ",");
                            return 'Math'->hypot($self->number((($distanceComma) <= length($arg) && ($distanceComma) >= 0 ? substr($arg, 0, ($distanceComma)) : java::lang::Object::jsubstring($arg, 0, ($distanceComma)))) - $layer->{gdObject}->CenterX(), $self->number((($distanceComma + 1) >= 0 && ($distanceComma + 1) <= length($arg) ? substr($arg, ($distanceComma + 1)) : java::lang::Object::jsubstring($arg, ($distanceComma + 1)))) - $layer->{gdObject}->CenterY());
                        }
                        if (("Distance" eq $method)) {
                            $self->collect($arg, $self->{other});
                            if ($self->{other}->isEmpty()) {
                                return 0.0;
                            }
                            my $target = $self->{other}->get(0)->{gdObject};
                            return 'Math'->hypot((((($target->CenterX() - $layer->{gdObject}->CenterX()) & 4294967295) ^ 2147483648) - 2147483648), (((($target->CenterY() - $layer->{gdObject}->CenterY()) & 4294967295) ^ 2147483648) - 2147483648));
                        }
                        if (("ChosenLevel" eq $method)) {
                            return $layer->{selector}->{chosen};
                        }
                        if (("ItemLevel" eq $method)) {
                            return $layer->{shop}->level($self->text($arg));
                        }
                        if (("Money" eq $method)) {
                            return $layer->{shop}->money($self->text($arg));
                        }
                        if (("Scale::Value" eq $method) || ("Scale::this.gdUtil.Value" eq $method)) {
                            return $layer->{gdObject}->{scaleX};
                        }
                        if (("Value" eq $method) || ("this.gdUtil.Value" eq $method)) {
                            return $self->{state}->{panelControls}->get($layer);
                        }
                        if (("DraggableSliderControl::this.gdUtil.Value" eq $method) || ("DraggableSliderControl::Value" eq $method)) {
                            return $self->{state}->{sliderValues}->getOrDefault($layer, 0.0);
                        }
                        if ((("PointX" eq $method) || ("PointY" eq $method)) && $self->{state}->hasPhysics() && $self->{state}->physics()->hasAnchor($layer, 'org::allbinary::game::canvas::GDInstructionOperands'->path('org::allbinary::game::canvas::GDInstructionOperands'->unquote($arg)))) {
                            return $self->{state}->physics()->anchorValue($layer, 'org::allbinary::game::canvas::GDInstructionOperands'->path('org::allbinary::game::canvas::GDInstructionOperands'->unquote($arg)), ("PointX" eq $method));
                        }
                        if (("PointX" eq $method) || ("PointY" eq $method)) {
                            my $horizontal = ("PointX" eq $method);
                            my $point = 'org::allbinary::game::canvas::GDInstructionOperands'->path('org::allbinary::game::canvas::GDInstructionOperands'->unquote($arg));
                            if ($self->{state}->hasOffsetOrigin($layer->{gdObject}, $point) && !($self->{state}->{platforms}->usesLayerBounds($layer))) {
                                return $self->{state}->spriteWorldPoint($layer->{gdObject}, $point, $horizontal);
                            }
                            my $coordinate = $self->{state}->pointOffset($layer, $point, ($horizontal ? 0 : 1), ($horizontal ? $self->{pointOffsetX} : $self->{pointOffsetY}));
                            my $scale = ($horizontal ? $layer->{gdObject}->{scaleX} : $layer->{gdObject}->{scaleY});
                            my $offset = java::lang::Object::jround_int(abs($scale) * $coordinate);
                            my $dimension = ($horizontal ? $layer->{gdObject}->{width} : $layer->{gdObject}->{height});
                            return (((((($horizontal ? $layer->getXP() : $layer->getYP())) + (($scale < 0.0 ? (((($dimension - $offset) & 4294967295) ^ 2147483648) - 2147483648) : $offset))) & 4294967295) ^ 2147483648) - 2147483648);
                        }
                        return $self->expressionProperty($layer->{gdObject}, $method);
                    }
                    # Java falls through to the next case
                }
            }
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unsupported numeric expression " . ($expression // 'null'));
        }
        if ($self->{arguments}->containsKey($expression)) {
            return (java::lang::Object::jstring($self->{arguments}->get($expression)) + 0);
        }
        if ($self->{state}->{eventNumbers}->containsKey($expression)) {
            return $self->{state}->{eventNumbers}->get($expression);
        }
        my $arrayStart = index($expression, "[");
        my $arrayEnd = index($expression, "].", (((($arrayStart + 1) & 4294967295) ^ 2147483648) - 2147483648));
        if ($arrayStart > 0 && $arrayEnd > $arrayStart && !($self->{state}->{structureStrings}->isEmpty())) {
            my $arrayName = 'org::allbinary::game::canvas::GDInstructionOperands'->path((($arrayStart) <= length($expression) && ($arrayStart) >= 0 ? substr($expression, 0, ($arrayStart)) : java::lang::Object::jsubstring($expression, 0, ($arrayStart))));
            my $item = java::lang::Object::jd2i($self->number((($arrayStart + 1) >= 0 && ($arrayEnd) <= length($expression) && ($arrayStart + 1) <= ($arrayEnd) ? substr($expression, ($arrayStart + 1), ($arrayEnd) - ($arrayStart + 1)) : java::lang::Object::jsubstring($expression, ($arrayStart + 1), ($arrayEnd)))));
            my $key = ($arrayName // 'null') . "[" . ($item // 'null') . ((($arrayEnd) >= 0 && ($arrayEnd) <= length($expression) ? substr($expression, ($arrayEnd)) : java::lang::Object::jsubstring($expression, ($arrayEnd))) // 'null');
            if ($self->{state}->{structureStrings}->containsKey($key)) {
                my $valueText = $self->{state}->{structureStrings}->get($key);
                return ((length($valueText) == 0) ? 0 : ($valueText + 0));
            }
        }
        my $dot = index($expression, ".");
        if ($dot > 0 && !((index($expression, "this.") == 0))) {
            $self->collect((($dot) <= length($expression) && ($dot) >= 0 ? substr($expression, 0, ($dot)) : java::lang::Object::jsubstring($expression, 0, ($dot))), $self->{other});
            if (!($self->{other}->isEmpty())) {
                my $owner = $self->sourceLayer($self->{other})->{gdObject};
                my $path = (($dot + 1) >= 0 && ($dot + 1) <= length($expression) ? substr($expression, ($dot + 1)) : java::lang::Object::jsubstring($expression, ($dot + 1)));
                my $bracket = index($path, "[");
                if ($bracket > 0 && (substr($path, -length("]")) eq "]")) {
                    my $fieldName = (($bracket) <= length($path) && ($bracket) >= 0 ? substr($path, 0, ($bracket)) : java::lang::Object::jsubstring($path, 0, ($bracket)));
                    if (!($self->{variables}->has($owner, $fieldName))) {
                        return 0.0;
                    }
                    my $array = $self->{variables}->get($owner, $fieldName);
                    my $index = java::lang::Object::jd2i($self->number((($bracket + 1) >= 0 && (length($path) - 1) <= length($path) && ($bracket + 1) <= (length($path) - 1) ? substr($path, ($bracket + 1), (length($path) - 1) - ($bracket + 1)) : java::lang::Object::jsubstring($path, ($bracket + 1), (length($path) - 1)))));
                    if (!(ref($array)->isArray()) || $index < 0 || $index >= 'java::lang::reflect::Array'->getLength($array)) {
                        return 0.0;
                    }
                    return (java::lang::Object::jstring('java::lang::reflect::Array'->get($array, $index)) + 0);
                }
                return $self->numericVariable($owner, $path);
            }
        }
        my $bracketStart = index($expression, "[");
        if ($bracketStart > 0 && (substr($expression, -length("]")) eq "]")) {
            my $container = (($bracketStart) <= length($expression) && ($bracketStart) >= 0 ? substr($expression, 0, ($bracketStart)) : java::lang::Object::jsubstring($expression, 0, ($bracketStart)));
            my $parent = $self->scope($container);
            my $field = 'org::allbinary::game::canvas::GDInstructionOperands'->path($container);
            if (!($self->{variables}->has($parent, $field))) {
                return 0.0;
            }
            my $values = $self->{variables}->get($parent, $field);
            if (!(ref($values)->isArray()) && (index((($bracketStart) >= 0 && ($bracketStart) <= length($expression) ? substr($expression, ($bracketStart)) : java::lang::Object::jsubstring($expression, ($bracketStart))), ".") >= 0)) {
                return $self->numericVariable($parent, $self->structurePath($expression));
            }
            my $nested = index($expression, "][", (((($bracketStart + 1) & 4294967295) ^ 2147483648) - 2147483648));
            if ($nested > 0 && (ref($values) eq 'ARRAY')) {
                my $row = java::lang::Object::jd2i($self->number((($bracketStart + 1) >= 0 && ($nested) <= length($expression) && ($bracketStart + 1) <= ($nested) ? substr($expression, ($bracketStart + 1), ($nested) - ($bracketStart + 1)) : java::lang::Object::jsubstring($expression, ($bracketStart + 1), ($nested)))));
                my $col = java::lang::Object::jd2i($self->number((($nested + 2) >= 0 && (length($expression) - 1) <= length($expression) && ($nested + 2) <= (length($expression) - 1) ? substr($expression, ($nested + 2), (length($expression) - 1) - ($nested + 2)) : java::lang::Object::jsubstring($expression, ($nested + 2), (length($expression) - 1)))));
                my $rows = $values;
                if ($row < 0 || $row >= scalar(@{$rows}) || $col < 0 || $col >= scalar(@{$rows->[$row]})) {
                    return 0.0;
                }
                return ($rows->[$row]->[$col] + 0);
            }
            my $index = java::lang::Object::jd2i($self->number((($bracketStart + 1) >= 0 && (length($expression) - 1) <= length($expression) && ($bracketStart + 1) <= (length($expression) - 1) ? substr($expression, ($bracketStart + 1), (length($expression) - 1) - ($bracketStart + 1)) : java::lang::Object::jsubstring($expression, ($bracketStart + 1), (length($expression) - 1)))));
            if (!(ref($values)->isArray()) || $index < 0 || $index >= 'java::lang::reflect::Array'->getLength($values)) {
                return 0.0;
            }
            my $entry = 'java::lang::reflect::Array'->get($values, $index);
            if (!defined($entry)) {
                return 0.0;
            }
            if ((defined($entry) && !ref($entry) && Scalar::Util::looks_like_number($entry))) {
                return (($entry) // java::lang::Object::jnpe());
            }
            return (java::lang::Object::jstring($entry) + 0);
        }
        return $self->numericVariable($self->scope($expression), 'org::allbinary::game::canvas::GDInstructionOperands'->path($expression));
}
{
    package org::allbinary::game::canvas::PositionFilter;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{target} = undef unless exists $self->{target};
        $self->{horizontal} = 0 unless exists $self->{horizontal};
        $self->{op} = undef unless exists $self->{op};
        $self->{threshold} = undef unless exists $self->{threshold};
        $self->{inverted} = 0 unless exists $self->{inverted};
    }
    

    sub new {
        my ($class, $target, $horizontal, $op, $threshold, $inverted) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{target} = $target;
            $self->{horizontal} = $horizontal;
            $self->{op} = $op;
            $self->{threshold} = $threshold;
            $self->{inverted} = $inverted;
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::StringBuilder ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
# use java::lang::reflect::Array ();
# use java::text::NumberFormat ();
use java::util::ArrayList ();
use java::util::HashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDRichText ();
# lazy: use org::allbinary::game::layer::SoftJoystickInterface ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDUtil ();
use org::allbinary::game::canvas::GDDialogueBox ();
use org::allbinary::game::canvas::GDCharacterSelector ();
# lazy: use org::allbinary::game::canvas::GDDirectories ();
# lazy: use org::allbinary::game::canvas::GDInstruction ();
use org::allbinary::game::canvas::GDLinkedGrid ();
use org::allbinary::game::canvas::GDWeaponHud ();
use org::allbinary::game::canvas::GDUpgradePicker ();

1;

