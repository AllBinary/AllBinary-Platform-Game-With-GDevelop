# Generated Code Do Not Modify

# Top-down controls integrated in seconds, retaining subpixel motion between frames. 
package org::allbinary::game::canvas::GDTopDownMotion;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{motions} = 'java::util::WeakHashMap'->new();
    $self->{bounds} = 'java::util::HashMap'->new();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->{motions}->clear();
        $self->{bounds}->clear();
}


sub grid {
    my ($self, $layer, $cellSize, $offsetX, $offsetY) = @_;
        my $motion = $self->motion($layer);
        $motion->{cellSize} = $cellSize;
        $motion->{offsetX} = $offsetX;
        $motion->{offsetY} = $offsetY;
}


sub usesGrid {
    my ($self, $layer) = @_;
        return $self->{motions}->containsKey($layer) && $self->{motions}->get($layer)->{cellSize} > 0;
}


sub velocity {
    my ($self, $layer, $horizontal) = @_;
        my $motion = $self->motion($layer);
        return ($horizontal ? $motion->{vx} : $motion->{vy});
}


sub angle {
    my ($self, $layer) = @_;
        return $self->motion($layer)->{movementAngle};
}


sub stoppingCell {
    my ($class, $position, $speed, $deceleration, $cellSize, $offset) = @_;
        my $distance = ($deceleration > 0.0 ? do { my $jl = $speed * abs($speed); my $jr = (2.0 * $deceleration); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } : 0);
        my $index = do { my $jl = ((((($position - $offset) & 4294967295) ^ 2147483648) - 2147483648) + $distance); my $jr = $cellSize; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        return (((($offset + (((($cellSize * java::lang::Object::jd2i((($speed < 0.0 ? POSIX::floor($index) : POSIX::ceil($index))))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub arrivalVelocity {
    my ($class, $distance, $limit, $deceleration, $dt) = @_;
        if ($dt <= 0.0) {
            return 0.0;
        }
        my $speed = ($deceleration > 0.0 ? java::lang::Object::jfmin($limit, sqrt(2.0 * $deceleration * ((((abs($distance)) & 4294967295) ^ 2147483648) - 2147483648))) : $limit);
        return 'Math'->copySign(java::lang::Object::jfmin($speed, do { my $jl = ((((abs($distance)) & 4294967295) ^ 2147483648) - 2147483648); my $jr = $dt; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }), $distance);
}


# throws Exception
sub animateDirection {
    my ($self, $layer, $prefix, $directions, $offset) = @_;
        my $body = $self->motion($layer);
        if ($directions < 1 || !($self->moving($layer))) {
            return;
        }
        my $degrees = ((atan2($body->{vy}, $body->{vx})) * 180 / 3.14159265358979) - $offset;
        my $heading = 'Math'->floorMod(int(java::lang::Object::jround_long($degrees * $directions / 360.0)), $directions);
        my $animation = $layer->{gdObject}->getAnimation(($prefix // 'null') . $heading);
        if ($layer->{gdObject}->setAnimation($animation)) {
            $layer->resetAnimation();
        }
}


sub active {
    my ($self, $layer, $state, $behavior) = @_;
        if ($state->enabled($layer, $behavior)) {
            return 1;
        }
        my $body = $self->motion($layer);
        $body->{controls} = 0;
        $body->{vx} = 0.0;
        $body->{vy} = 0.0;
        $body->{remainderX} = 0.0;
        $body->{remainderY} = 0.0;
        $body->{brakingX} = 0;
        $body->{brakingY} = 0;
        $body->{barriers}->clear();
        return 0;
}


sub usePixelIsometry {
    my ($self, $layer) = @_;
        $self->motion($layer)->{pixelIsometric} = 1;
}


sub needsBounds {
    my ($self) = @_;
        return $self->{bounds}->isEmpty();
}


sub registerBounds {
    my ($self, $name, $animation, $originX, $originY, $polygons) = @_;
        my $rectangles = 'java::util::ArrayList'->new();
        for my $points (@{java::lang::Object::jforeach($polygons)}) {
            if (scalar(@{$points}) < 6) {
                next;
            }
            my $left = $points->[0];
            my $right = $left;
            my $top = $points->[1];
            my $bottom = $top;
            for (my $i = 2; $i < scalar(@{$points}); $i = (((($i + (2)) & 4294967295) ^ 2147483648) - 2147483648)) {
                $left = java::lang::Object::jfmin($left, $points->[$i]);
                $right = java::lang::Object::jfmax($right, $points->[$i]);
                $top = java::lang::Object::jfmin($top, $points->[$i + 1]);
                $bottom = java::lang::Object::jfmax($bottom, $points->[$i + 1]);
            }
            if ($right > $left && $bottom > $top) {
                $rectangles->add([java::lang::Object::jd2i(POSIX::floor($left - $originX)), java::lang::Object::jd2i(POSIX::floor($top - $originY)), java::lang::Object::jd2i(POSIX::ceil($right - $originX)), java::lang::Object::jd2i(POSIX::ceil($bottom - $originY))]);
            }
        }
        $self->{bounds}->put(($name // 'null') . "/" . $animation, $rectangles->toArray([(undef) x (0)]));
}


sub motion {
    my ($self, $layer) = @_;
        if (!($self->{motions}->containsKey($layer))) {
            $self->{motions}->put($layer, 'org::allbinary::game::canvas::GDTopDownMotion::Motion'->new());
        }
        return $self->{motions}->get($layer);
}


sub movingAround {
    my ($self, $layer, $center, $tolerance) = @_;
        if (!($self->moving($layer))) {
            return 0;
        }
        my $body = $self->motion($layer);
        my $delta = ((atan2($body->{vy}, $body->{vx})) * 180 / 3.14159265358979) - $center;
        return abs('Math'->IEEEremainder($delta, 360.0)) <= $tolerance;
}


sub moving {
    my ($self, $layer) = @_;
        my $body = $self->{motions}->get($layer);
        return defined($body) && ($body->{vx} != 0.0 || $body->{vy} != 0.0);
}


sub remappedControls {
    my ($self, $layer, $state, $behavior, $up, $left, $down, $right) = @_;
        if (!($state->enabled($layer, $behavior))) {
            return;
        }
        if (!((length($up) == 0)) && $state->held($up)) {
            $self->control($layer, "Up");
        }
        if (!((length($left) == 0)) && $state->held($left)) {
            $self->control($layer, "Left");
        }
        if (!((length($down) == 0)) && $state->held($down)) {
            $self->control($layer, "Down");
        }
        if (!((length($right) == 0)) && $state->held($right)) {
            $self->control($layer, "Right");
        }
}


sub control {
    my ($self, $layer, $name) = @_;
        my $body = $self->motion($layer);
        if ((lc("Left") eq lc($name))) {
            $body->{controls} = (((($body->{controls} | (1)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        if ((lc("Right") eq lc($name))) {
            $body->{controls} = (((($body->{controls} | (2)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        if ((lc("Up") eq lc($name))) {
            $body->{controls} = (((($body->{controls} | (4)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        if ((lc("Down") eq lc($name))) {
            $body->{controls} = (((($body->{controls} | (8)) & 4294967295) ^ 2147483648) - 2147483648);
        }
}


sub useNavigationCollision {
    my ($self, $layer) = @_;
        $self->motion($layer)->{navigationCollision} = 1;
}


sub separate {
    my ($self, $layer, $obstacle) = @_;
        my $body = $self->motion($layer);
        if (!($body->{barriers}->contains($obstacle))) {
            $body->{barriers}->add($obstacle);
        }
        $self->pushOut($layer, $obstacle, $body);
}


sub pushOut {
    my ($self, $layer, $obstacle, $body) = @_;
        my $surfaces = $obstacle->{tileSurfaces};
        if (!java::lang::Object::jsame($surfaces, ($org::allbinary::game::layer::GDGameLayer::NO_TILE_SURFACES // java::lang::Object::jstatic('org::allbinary::game::layer::GDGameLayer', 'NO_TILE_SURFACES')))
            ) {
            for (my $i = 0; $i < scalar(@{$surfaces}); $i = (((($i + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->separateRectangle($layer, $body, (((($obstacle->getXP() + $surfaces->[$i]) & 4294967295) ^ 2147483648) - 2147483648), (((($obstacle->getYP() + $surfaces->[$i + 1]) & 4294967295) ^ 2147483648) - 2147483648), (((($obstacle->getXP() + $surfaces->[$i + 2]) & 4294967295) ^ 2147483648) - 2147483648), (((($obstacle->getYP() + $surfaces->[$i + 3]) & 4294967295) ^ 2147483648) - 2147483648));
            }
            return;
        }
        my $key = ($obstacle->{gdObject}->{name} // 'null') . "/" . $obstacle->{gdObject}->{animation};
        if ($self->{bounds}->containsKey($key)) {
            for my $rectangle (@{java::lang::Object::jforeach($self->{bounds}->get($key))}) {
                $self->separateRectangle($layer, $body, (((($obstacle->getXP() + $rectangle->[0]) & 4294967295) ^ 2147483648) - 2147483648), (((($obstacle->getYP() + $rectangle->[1]) & 4294967295) ^ 2147483648) - 2147483648), (((($obstacle->getXP() + $rectangle->[2]) & 4294967295) ^ 2147483648) - 2147483648), (((($obstacle->getYP() + $rectangle->[3]) & 4294967295) ^ 2147483648) - 2147483648));
            }
        } else {
            $self->separateRectangle($layer, $body, $obstacle->getXP(), $obstacle->getYP(), (((($obstacle->getXP() + $obstacle->{gdObject}->{width}) & 4294967295) ^ 2147483648) - 2147483648), (((($obstacle->getYP() + $obstacle->{gdObject}->{height}) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub separateRectangle {
    my ($self, $layer, $body, $minX, $minY, $maxX, $maxY) = @_;
        my $x = $layer->getXP();
        my $y = $layer->getYP();
        my $key = ($layer->{gdObject}->{name} // 'null') . "/" . $layer->{gdObject}->{animation};
        my $shapes = $self->{bounds}->get($key);
        if (defined($shapes)) {
            for my $shape (@{java::lang::Object::jforeach($shapes)}) {
                $self->resolveOverlap($layer, $body, (((($layer->getXP() + $shape->[2] - $minX) & 4294967295) ^ 2147483648) - 2147483648), (((($maxX - $layer->getXP() - $shape->[0]) & 4294967295) ^ 2147483648) - 2147483648), (((($layer->getYP() + $shape->[3] - $minY) & 4294967295) ^ 2147483648) - 2147483648), (((($maxY - $layer->getYP() - $shape->[1]) & 4294967295) ^ 2147483648) - 2147483648));
            }
        } else {
            $self->resolveOverlap($layer, $body, (((($x + $layer->{gdObject}->{width} - $minX) & 4294967295) ^ 2147483648) - 2147483648), (((($maxX - $x) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $layer->{gdObject}->{height} - $minY) & 4294967295) ^ 2147483648) - 2147483648), (((($maxY - $y) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub resolveOverlap {
    my ($self, $layer, $body, $left, $right, $top, $bottom) = @_;
        my $x = $layer->getXP();
        my $y = $layer->getYP();
        if ($left <= 0 || $right <= 0 || $top <= 0 || $bottom <= 0) {
            return;
        }
        if (List::Util::min($left, $right) < List::Util::min($top, $bottom)) {
            $layer->setPosition((((($x + (($left < $right ? ((((-($left)) & 4294967295) ^ 2147483648) - 2147483648) : $right))) & 4294967295) ^ 2147483648) - 2147483648), $y, $layer->getZP());
            $body->{vx} = 0.0;
            $body->{remainderX} = 0.0;
        } else {
            $layer->setPosition($x, (((($y + (($top < $bottom ? ((((-($top)) & 4294967295) ^ 2147483648) - 2147483648) : $bottom))) & 4294967295) ^ 2147483648) - 2147483648), $layer->getZP());
            $body->{vy} = 0.0;
            $body->{remainderY} = 0.0;
        }
        $layer->updateGDObject(0);
}


sub ignoreDefaultControls {
    my ($self, $layer, $ignore) = @_;
        $self->motion($layer)->{defaultControls} = ($ignore ? 0 : 1);
}


sub setting {
    my ($self, $layer, $speed, $initial) = @_;
        my $motion = $self->motion($layer);
        my $setting = ($speed ? $motion->{speedSetting} : $motion->{decelerationSetting});
        return ($setting < 0.0 ? $initial : $setting);
}


sub configure {
    my ($self, $layer, $speed, $value) = @_;
        if ($speed) {
            do { my $jo = $self->motion($layer); $jo->{speedSetting} = java::lang::Object::jfmax(0, $value) };
        } else {
            do { my $jo = $self->motion($layer); $jo->{decelerationSetting} = java::lang::Object::jfmax(0, $value) };
        }
}


# throws Exception
sub step {
    my ($self, $layer, $state, $elapsed, $initialControls, $diagonals, $defaultSpeed, $acceleration, $defaultDeceleration, $rotate, $turnRate, $offset, $movementOffset) = @_;
        my $body = $self->motion($layer);
        my $speed = ($body->{speedSetting} < 0.0 ? $defaultSpeed : $body->{speedSetting});
        my $defaults = ($body->{defaultControls} < 0 ? $initialControls : $body->{defaultControls} == 1);
        my $deceleration = ($body->{decelerationSetting} < 0.0 ? $defaultDeceleration : $body->{decelerationSetting});
        my $dt = List::Util::max(0, $elapsed) * 0.001;
        my $keys = $body->{controls};
        $body->{controls} = 0;
        my $x = ((((((($keys & 2) != 0 || $defaults && $state->held("Right") ? 1 : 0)) - ((($keys & 1) != 0 || $defaults && $state->held("Left") ? 1 : 0))) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (!($diagonals) && $x != 0 ? 0 : ((((((($keys & 8) != 0 || $defaults && $state->held("Down") ? 1 : 0)) - ((($keys & 4) != 0 || $defaults && $state->held("Up") ? 1 : 0))) & 4294967295) ^ 2147483648) - 2147483648));
        my $grid = $body->{cellSize} > 0 && $movementOffset == 0.0;
        my $brakeX = $grid && $x == 0 && abs($body->{vx}) > 0.00001;
        my $brakeY = $grid && $y == 0 && abs($body->{vy}) > 0.00001;
        if ($brakeX && !($body->{brakingX})) {
            $body->{targetX} = 'org::allbinary::game::canvas::GDTopDownMotion'->stoppingCell($layer->getXP(), $body->{vx}, $deceleration, $body->{cellSize}, $body->{offsetX});
        }
        if ($brakeY && !($body->{brakingY})) {
            $body->{targetY} = 'org::allbinary::game::canvas::GDTopDownMotion'->stoppingCell($layer->getYP(), $body->{vy}, $deceleration, $body->{cellSize}, $body->{offsetY});
        }
        $body->{brakingX} = $brakeX;
        $body->{brakingY} = $brakeY;
        my $active = $x != 0 || $y != 0;
        my $heading = atan2($y, $x) + (($movementOffset) * 3.14159265358979 / 180);
        my $goalX = ($active ? $speed * cos($heading) : 0);
        my $goalY = ($active ? $speed * sin($heading) : 0);
        my $difference = 'Math'->hypot($goalX - $body->{vx}, $goalY - $body->{vy});
        my $limit = $dt * (($active ? $acceleration : $deceleration));
        if ($difference <= $limit) {
            $body->{vx} = $goalX;
            $body->{vy} = $goalY;
        } else {
            $body->{vx} += do { my $jl = ($goalX - $body->{vx}) * $limit; my $jr = $difference; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            $body->{vy} += do { my $jl = ($goalY - $body->{vy}) * $limit; my $jr = $difference; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        }
        if ($brakeX) {
            $body->{vx} = 'org::allbinary::game::canvas::GDTopDownMotion'->arrivalVelocity((((((0 + $body->{targetX}) - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), $speed, $deceleration, $dt);
            if (!($diagonals)) {
                $body->{vy} = 0.0;
            }
        }
        if ($brakeY) {
            $body->{vy} = 'org::allbinary::game::canvas::GDTopDownMotion'->arrivalVelocity((((((0 + $body->{targetY}) - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648), $speed, $deceleration, $dt);
            if (!($diagonals)) {
                $body->{vx} = 0.0;
            }
        }
        if (!($self->moving($layer))) {
            $body->{barriers}->clear();
            return;
        }
        $body->{movementAngle} = ((atan2($body->{vy}, $body->{vx})) * 180 / 3.14159265358979);
        if ($body->{pixelIsometric}) {
            my $projected = sqrt(0.5) * $dt;
            $body->{remainderX} += ($body->{vx} - $body->{vy}) * $projected;
            $body->{remainderY} += ($body->{vx} + $body->{vy}) * $projected * 0.5;
        } else {
            $body->{remainderX} += $body->{vx} * $dt;
            $body->{remainderY} += $body->{vy} * $dt;
        }
        my $dx = java::lang::Object::jd2i($body->{remainderX});
        my $dy = java::lang::Object::jd2i($body->{remainderY});
        $body->{remainderX} -= $dx;
        $body->{remainderY} -= $dy;
        if ($rotate) {
            my $diff = 'Math'->IEEEremainder(((atan2($body->{vy}, $body->{vx})) * 180 / 3.14159265358979) + $offset - $layer->{gdObject}->Angle(), 360);
            $body->{remainderAngle} += java::lang::Object::jfmax(-$turnRate * $dt, java::lang::Object::jfmin($diff, $turnRate * $dt));
            my $change = java::lang::Object::jd2i($body->{remainderAngle});
            $body->{remainderAngle} -= $change;
            if ($change != 0) {
                $layer->{gdObject}->setAngle(((int(((((($layer->{gdObject}->Angle() + $change) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768), $layer);
            }
        }
        if ($brakeX && (((($layer->getXP() + $dx) & 4294967295) ^ 2147483648) - 2147483648) == $body->{targetX}) {
            $body->{vx} = 0.0;
            $body->{remainderX} = 0.0;
        }
        if ($brakeY && (((($layer->getYP() + $dy) & 4294967295) ^ 2147483648) - 2147483648) == $body->{targetY}) {
            $body->{vy} = 0.0;
            $body->{remainderY} = 0.0;
        }
        my $nextX = (((($layer->getXP() + $dx) & 4294967295) ^ 2147483648) - 2147483648);
        my $nextY = (((($layer->getYP() + $dy) & 4294967295) ^ 2147483648) - 2147483648);
        if ($body->{navigationCollision} && !($state->{navigation}->traversable($nextX, $nextY))) {
            if ($state->{navigation}->traversable($nextX, $layer->getYP())) {
                $nextY = $layer->getYP();
            } elsif ($state->{navigation}->traversable($layer->getXP(), $nextY)) {
                $nextX = $layer->getXP();
            } else {
                $nextX = $layer->getXP();
                $nextY = $layer->getYP();
            }
        }
        $body->{navigationCollision} = 0;
        $layer->setPosition($nextX, $nextY, $layer->getZP());
        $layer->updateGDObject($elapsed);
        for my $barrier (@{java::lang::Object::jforeach($body->{barriers})}) {
            if (!($barrier->isDestroyed())) {
                $self->pushOut($layer, $barrier, $body);
            }
        }
        $body->{barriers}->clear();
}
{
    package org::allbinary::game::canvas::GDTopDownMotion::Motion;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{vx} = 0.0 unless exists $self->{vx};
        $self->{vy} = 0.0 unless exists $self->{vy};
        $self->{remainderX} = 0.0 unless exists $self->{remainderX};
        $self->{remainderY} = 0.0 unless exists $self->{remainderY};
        $self->{remainderAngle} = 0.0 unless exists $self->{remainderAngle};
        $self->{movementAngle} = 0.0 unless exists $self->{movementAngle};
        $self->{speedSetting} = -1;
        $self->{decelerationSetting} = -1;
        $self->{defaultControls} = -1;
        $self->{controls} = 0 unless exists $self->{controls};
        $self->{cellSize} = 0 unless exists $self->{cellSize};
        $self->{offsetX} = 0 unless exists $self->{offsetX};
        $self->{offsetY} = 0 unless exists $self->{offsetY};
        $self->{brakingX} = 0 unless exists $self->{brakingX};
        $self->{brakingY} = 0 unless exists $self->{brakingY};
        $self->{pixelIsometric} = 0 unless exists $self->{pixelIsometric};
        $self->{navigationCollision} = 0 unless exists $self->{navigationCollision};
        $self->{targetX} = 0 unless exists $self->{targetX};
        $self->{targetY} = 0 unless exists $self->{targetY};
        $self->{barriers} = 'java::util::ArrayList'->new();
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
use java::util::HashMap ();
use java::util::WeakHashMap ();
use org::allbinary::game::layer::GDGameLayer ();

1;

