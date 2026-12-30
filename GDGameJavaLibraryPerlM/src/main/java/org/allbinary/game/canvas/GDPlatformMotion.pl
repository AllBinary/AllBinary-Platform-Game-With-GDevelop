# Generated Code Do Not Modify

# Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
package org::allbinary::game::canvas::GDPlatformMotion;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

our $WHOLE_OBJECT = [(0) x (0)];

sub _init_fields {
    my ($self) = @_;
    $self->{bodies} = 'java::util::WeakHashMap'->new();
    $self->{bounds} = 'java::util::IdentityHashMap'->new();
    $self->{surfaces} = 'java::util::ArrayList'->new();
    $self->{ladders} = 'java::util::ArrayList'->new();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub body {
    my ($self, $layer) = @_;
        if (!($self->{bodies}->containsKey($layer))) {
            $self->{bodies}->put($layer, 'org::allbinary::game::canvas::GDPlatformMotion::Body'->new());
        }
        return $self->{bodies}->get($layer);
}


sub reset {
    my ($self) = @_;
        $self->{surfaces}->clear();
        $self->{ladders}->clear();
        $self->{bodies}->clear();
        $self->{bounds}->clear();
}


sub beginFrame {
    my ($self) = @_;
        $self->{surfaces}->clear();
        $self->{ladders}->clear();
}


sub addLadders_j1 {
    my ($self, $platforms) = @_;
        $self->{ladders}->add($platforms);
}


sub addLadders_j2 {
    my ($self, $platforms, $rectangles) = @_;
        $self->addLadders($platforms);
        $self->{bounds}->put($platforms, $rectangles);
}

sub addLadders {
    my ($invocant, @arguments) = @_;
    return addLadders_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return addLadders_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method addLadders takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub addJumpThroughTiles {
    my ($self, $platforms, $rectangles) = @_;
        $self->addSurfaces($platforms, $rectangles);
        for (my $i = 0; $i < $platforms->size(); $i++) {
            $self->jumpThrough($platforms->get($i), 1);
        }
}


sub onLadder {
    my ($self, $layer) = @_;
        return $self->body($layer)->{climbing};
}


# throws Exception
sub nearLadder {
    my ($self, $layer) = @_;
        my $mid = (((($layer->getXP() + int($layer->{gdObject}->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        for my $list (@{java::lang::Object::jforeach($self->{ladders})}) {
            for (my $i = 0; $i < $list->size(); $i++) {
                my $ladder = $list->get($i);
                if ($ladder->isDestroyed()) {
                    next;
                }
                if ($self->{bounds}->containsKey($list)) {
                    my $rectangles = $self->{bounds}->get($list);
                    for (my $r = 0; $r < scalar(@{$rectangles}); $r = (((($r + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
                        my $left = (((($ladder->getXP() + $rectangles->[$r]) & 4294967295) ^ 2147483648) - 2147483648);
                        my $top = (((($ladder->getYP() + $rectangles->[$r + 1]) & 4294967295) ^ 2147483648) - 2147483648);
                        if ($mid >= $left && $mid < (((($left + $rectangles->[$r + 2]) & 4294967295) ^ 2147483648) - 2147483648) && $layer->getY2() > $top && $layer->getYP() < (((($top + $rectangles->[$r + 3]) & 4294967295) ^ 2147483648) - 2147483648)) {
                            return 1;
                        }
                    }
                    next;
                }
                if ($mid >= $ladder->getXP() && $mid < $ladder->getX2() && $layer->getY2() > $ladder->getYP() && $layer->getYP() < $ladder->getY2()) {
                    return 1;
                }
            }
        }
        return 0;
}


sub addSurfaces_j1 {
    my ($self, $platforms) = @_;
        $self->{surfaces}->add($platforms);
}


sub contains {
    my ($self, $target, $x, $y) = @_;
        for my $list (@{java::lang::Object::jforeach($self->{bounds}->keySet())}) {
            if (!($list->contains($target))) {
                next;
            }
            my $rectangles = $self->{bounds}->get($list);
            for (my $r = 0; $r < scalar(@{$rectangles}); $r = (((($r + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $left = (((($target->getXP() + $rectangles->[$r]) & 4294967295) ^ 2147483648) - 2147483648);
                my $top = (((($target->getYP() + $rectangles->[$r + 1]) & 4294967295) ^ 2147483648) - 2147483648);
                if ($x >= $left && $x < (((($left + $rectangles->[$r + 2]) & 4294967295) ^ 2147483648) - 2147483648) && $y >= $top && $y < (((($top + $rectangles->[$r + 3]) & 4294967295) ^ 2147483648) - 2147483648)) {
                    return 1;
                }
            }
            return 0;
        }
        return $x >= $target->getXP() && $x < $target->getX2() && $y >= $target->getYP() && $y < $target->getY2();
}


sub addSurfaces_j2 {
    my ($self, $platforms, $rectangles) = @_;
        $self->addSurfaces($platforms);
        $self->{bounds}->put($platforms, $rectangles);
}

sub addSurfaces {
    my ($invocant, @arguments) = @_;
    return addSurfaces_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return addSurfaces_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method addSurfaces takes " . scalar(@arguments) . " arguments";
}


sub falling {
    my ($self, $layer) = @_;
        return $self->body($layer)->{vy} > 0.0;
}


sub grounded {
    my ($self, $layer) = @_;
        return $self->body($layer)->{grounded};
}


sub markFootOrigin {
    my ($self, $layer) = @_;
        $self->body($layer)->{footOrigin} = 1;
}


sub canJump {
    my ($self, $layer) = @_;
        my $body = $self->body($layer);
        return !($body->{paused}) && ($body->{canJump} || $body->{remainingMillis} > 0);
}


sub allowJump {
    my ($self, $layer) = @_;
        $self->body($layer)->{canJump} = 1;
}


sub jumpSpeed_j1 {
    my ($self, $layer) = @_;
        return $self->body($layer)->{jumpSpeed};
}


# throws Exception
sub configureEvaluator {
    my ($self, $characters, $gravity, $maxFall, $maxSpeed, $sustain, $height) = @_;
        for (my $index = 0; $index < $characters->size(); $index++) {
            my $layer = $characters->get($index);
            my $body = $self->body($layer);
            if ($body->{evaluator}) {
                next;
            }
            $body->{evaluator} = 1;
            $body->{gravity} = $gravity;
            $body->{maxFall} = $maxFall;
            $body->{maxSpeed} = $maxSpeed;
            $self->setJumpSustain($layer, $sustain);
            $self->jumpHeight($layer, $height);
        }
}


sub gravity_j1 {
    my ($self, $layer) = @_;
        return $self->body($layer)->{gravity};
}


sub maxFall_j1 {
    my ($self, $layer) = @_;
        return $self->body($layer)->{maxFall};
}


sub sustain_j1 {
    my ($self, $layer) = @_;
        return $self->body($layer)->{sustainDuration};
}


sub gravity_j2 {
    my ($self, $layer, $value) = @_;
        my $body = $self->body($layer);
        $body->{gravity} = java::lang::Object::jfmax(0, $value);
        $body->{customGravity} = 1;
}

sub gravity {
    my ($invocant, @arguments) = @_;
    return gravity_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return gravity_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method gravity takes " . scalar(@arguments) . " arguments";
}


sub maxFall_j2 {
    my ($self, $layer, $value) = @_;
        my $body = $self->body($layer);
        $body->{maxFall} = java::lang::Object::jfmax(0, $value);
        $body->{customMaxFall} = 1;
}

sub maxFall {
    my ($invocant, @arguments) = @_;
    return maxFall_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return maxFall_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method maxFall takes " . scalar(@arguments) . " arguments";
}


sub sustain_j2 {
    my ($self, $layer, $value) = @_;
        my $body = $self->body($layer);
        $body->{sustainDuration} = java::lang::Object::jfmax(0, $value);
        $body->{customSustain} = 1;
}

sub sustain {
    my ($invocant, @arguments) = @_;
    return sustain_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return sustain_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method sustain takes " . scalar(@arguments) . " arguments";
}


sub jumpHeight {
    my ($self, $layer, $height) = @_;
        my $body = $self->body($layer);
        $self->jumpSpeed($layer, ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformerTrajectory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformerTrajectory'))->speedForHeight($height, $body->{sustainDuration}, $body->{gravity}, $body->{maxFall}));
}


sub drawJump {
    my ($self, $layer, $painter) = @_;
        my $body = $self->body($layer);
        my $frequency = 30;
        my $samples = ((((3 * $frequency) & 4294967295) ^ 2147483648) - 2147483648);
        my $x = [(0) x ($samples)];
        my $held = [(0) x ($samples)];
        my $released = [(0) x ($samples)];
        my $speed = $self->maximumSpeed($layer);
        for (my $index = 0; $index < $samples; $index++) {
            my $time = do { my $jl = $index; my $jr = $frequency; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            $x->[$index] = int(java::lang::Object::jround_long($speed * $time));
            $held->[$index] = int(java::lang::Object::jround_long(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformerTrajectory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformerTrajectory'))->jumpY($time, $body->{sustainDuration}, $body->{jumpSpeed}, $body->{gravity}, $body->{maxFall})));
            $released->[$index] = int(java::lang::Object::jround_long(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformerTrajectory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformerTrajectory'))->jumpY($time, 0, $body->{jumpSpeed}, $body->{gravity}, $body->{maxFall})));
        }
        $painter->drawBand($x, $held, $released);
}


sub evaluateJump {
    my ($self, $layer, $property, $value, $sustain) = @_;
        my $body = $self->body($layer);
        my $speed = $body->{jumpSpeed};
        if (($property eq "JumpY")) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformerTrajectory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformerTrajectory'))->jumpY($value, $sustain, $speed, $body->{gravity}, $body->{maxFall});
        }
        if (($property eq "JumpPeakTime") || ($property eq "JumpPeakY")) {
            my $peak = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformerTrajectory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformerTrajectory'))->peakTime($sustain, $speed, $body->{gravity}, $body->{maxFall});
            return (($property eq "JumpPeakTime") ? $peak : ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformerTrajectory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformerTrajectory'))->jumpY($peak, $sustain, $speed, $body->{gravity}, $body->{maxFall}));
        }
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformerTrajectory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformerTrajectory'))->crossingTime($value, ($property eq "JumpDownTime"), $sustain, $speed, $body->{gravity}, $body->{maxFall});
}


sub jumpSpeed_j2 {
    my ($self, $layer, $value) = @_;
        my $body = $self->body($layer);
        $body->{jumpSpeed} = java::lang::Object::jfmax(0, $value);
        $body->{customJumpSpeed} = 1;
}

sub jumpSpeed {
    my ($invocant, @arguments) = @_;
    return jumpSpeed_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return jumpSpeed_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method jumpSpeed takes " . scalar(@arguments) . " arguments";
}


sub coyoteTime {
    my ($self, $layer, $seconds) = @_;
        my $body = $self->body($layer);
        if ($body->{initialStep}) {
            $body->{canJump} = 0;
        }
        $body->{graceMillis} = List::Util::max(0, java::lang::Object::jround_long($seconds * 1000.0));
}


sub canCoyoteJump {
    my ($self, $layer) = @_;
        return $self->body($layer)->{remainingMillis} > 0;
}


sub jumping {
    my ($self, $layer) = @_;
        return !($self->onLadder($layer)) && $self->body($layer)->{vy} < 0.0;
}


sub hasBodies {
    my ($self) = @_;
        return !($self->{bodies}->isEmpty());
}


sub usesLayerBounds {
    my ($self, $layer) = @_;
        return $self->{bodies}->containsKey($layer) && $self->body($layer)->{maxSpeed} > 0.0;
}


sub horizontalSpeed {
    my ($self, $layer) = @_;
        return $self->body($layer)->{vx};
}


sub moving {
    my ($self, $layer) = @_;
        my $body = $self->body($layer);
        return $body->{vx} != 0.0 || $body->{vy} != 0.0 || $body->{move} != 0;
}


sub movingEvenALittle {
    my ($self, $layer) = @_;
        my $body = $self->body($layer);
        return $body->{vx} != 0.0 || $body->{vy} != 0.0;
}


sub setMaximumSpeed {
    my ($self, $layer, $value) = @_;
        do { my $jo = $self->body($layer); $jo->{speedLimit} = java::lang::Object::jfmax(0, $value) };
}


sub maximumSpeed {
    my ($self, $layer) = @_;
        my $body = $self->body($layer);
        return ($body->{speedLimit} >= 0.0 ? $body->{speedLimit} : $body->{maxSpeed});
}


sub ignoreControls {
    my ($self, $layer, $ignore) = @_;
        $self->body($layer)->{ignoreControls} = $ignore;
}


sub jumpThrough {
    my ($self, $layer, $jumpThrough) = @_;
        $self->body($layer)->{jumpThrough} = $jumpThrough;
}


sub active {
    my ($self, $layer, $active) = @_;
        $self->body($layer)->{paused} = !($active);
}


sub configureDive {
    my ($self, $layer, $speed, $gravity, $limit) = @_;
        my $body = $self->body($layer);
        $body->{diveSpeed} = $speed;
        $body->{diveGravity} = $gravity;
        $body->{diveLimit} = $limit;
}


sub configureDash {
    my ($self, $layer, $initial, $acceleration, $maximum, $gravity, $minimumTime, $maximumTime) = @_;
        my $body = $self->body($layer);
        $body->{dashInitial} = $initial;
        $body->{dashAcceleration} = $acceleration;
        $body->{dashMax} = $maximum;
        $body->{dashGravity} = $gravity;
        $body->{minDuration} = $minimumTime;
        $body->{maxDuration} = $maximumTime;
}


sub dash {
    my ($self, $layer) = @_;
        $self->body($layer)->{dashHeld} = 1;
}


sub dive {
    my ($self, $layer) = @_;
        my $body = $self->body($layer);
        if (!($body->{paused}) && !($body->{grounded}) && !($body->{diving}) && $body->{vy} != 0.0) {
            $body->{requestDive} = 1;
        }
}


sub setJumpSustain {
    my ($self, $layer, $seconds) = @_;
        my $body = $self->body($layer);
        if (!($body->{customSustain})) {
            $body->{sustainDuration} = java::lang::Object::jfmax(0, $seconds);
        }
}


sub mapControls {
    my ($self, $layer, $up, $left, $down, $right, $jump) = @_;
        $self->body($layer)->{controls} = [$up, $left, $down, $right, $jump];
}


sub remappedControls {
    my ($self, $layer, $state, $defaults) = @_;
        my $body = $self->body($layer);
        if (scalar(@{$body->{controls}}) == 0) {
            if ($defaults) {
                $self->defaultControls($layer, $state);
            }
            return;
        }
        if ($body->{ignoreControls} || $body->{paused}) {
            return;
        }
        if ($state->held($body->{controls}->[0])) {
            $self->control($layer, "Up");
        }
        if ($state->held($body->{controls}->[1])) {
            $self->control($layer, "Left");
        }
        if ($state->held($body->{controls}->[2])) {
            $self->control($layer, "Down");
        }
        if ($state->held($body->{controls}->[3])) {
            $self->control($layer, "Right");
        }
        $body->{jumpHeld} = $state->held($body->{controls}->[4]);
        if ($state->justPressed($body->{controls}->[4])) {
            $self->control($layer, "Jump");
        }
}


sub defaultControls {
    my ($self, $layer, $state) = @_;
        my $body = $self->body($layer);
        if ($body->{ignoreControls} || $body->{paused}) {
            return;
        }
        if (!($self->{ladders}->isEmpty())) {
            if ($state->held("Up")) {
                $self->control($layer, "Up");
            }
            if ($state->held("Down")) {
                $self->control($layer, "Down");
            }
        }
        if ($state->held("Left")) {
            $self->control($layer, "Left");
        }
        if ($state->held("Right")) {
            $self->control($layer, "Right");
        }
        $body->{jumpHeld} = $state->held("Space") || $state->held("Up") || $state->held("LShift");
        if ($state->justPressed("Space") || $state->justPressed("Up") || $state->justPressed("LShift")) {
            $self->control($layer, "Jump");
        }
}


sub touchControls {
    my ($self, $layer, $state, $mapper, $sticks, $buttons) = @_;
        my $body = $self->body($layer);
        if ($body->{paused} || !($state->enabled($layer, $mapper))) {
            $body->{touchJumpHeld} = 0;
            return;
        }
        for (my $i = 0; $i < $sticks->size(); $i++) {
            my $stick = $sticks->get($i);
            if ($state->joystick($stick, 0) <= 0.2) {
                next;
            }
            my $direction = $state->joystick($stick, 1);
            my $angle = abs($direction);
            if ($angle < 67.5) {
                $self->control($layer, "Right");
            }
            if ($angle > 112.5) {
                $self->control($layer, "Left");
            }
            if (!($self->{ladders}->isEmpty()) && $angle > 22.5 && $angle < 157.5) {
                $self->control($layer, ($direction < 0.0 ? "Up" : "Down"));
            }
            last;
        }
        my $pressed = $state->pressingAny($buttons);
        if ($pressed && !($body->{touchJumpHeld})) {
            $self->control($layer, "Jump");
        }
        $body->{touchJumpHeld} = $pressed;
        $body->{jumpHeld} |= $pressed;
}


sub control {
    my ($self, $layer, $command) = @_;
        my $body = $self->body($layer);
        if ((lc("Jump") eq lc($command))) {
            $body->{jump} = 1;
            $body->{jumpHeld} = 1;
        }
        if ((lc("Ladder") eq lc($command))) {
            $body->{grabLadder} = 1;
        }
        if ((lc("Up") eq lc($command))) {
            $body->{climb} = -1;
        }
        if ((lc("Down") eq lc($command))) {
            $body->{climb} = 1;
        }
        if ((lc("Right") eq lc($command))) {
            (++$body->{move} > 2147483647 && ($body->{move} = -2147483648));
        }
        if ((lc("Left") eq lc($command))) {
            (--$body->{move} < -2147483648 && ($body->{move} = 2147483647));
        }
}


# throws Exception
sub step {
    my ($self, $layer, $elapsed, $gravity, $maxFall, $jump, $maxSpeed, $acceleration, $deceleration) = @_;
        if ($elapsed <= 0 || $layer->isDestroyed()) {
            return;
        }
        my $body = $self->body($layer);
        if (!($body->{customJumpSpeed})) {
            $body->{jumpSpeed} = $jump;
        }
        if (!($body->{customGravity})) {
            $body->{gravity} = $gravity;
        }
        if (!($body->{customMaxFall})) {
            $body->{maxFall} = $maxFall;
        }
        if ($body->{paused}) {
            return;
        }
        $body->{maxSpeed} = $maxSpeed;
        my $limit = $self->maximumSpeed($layer);
        my $seconds = List::Util::min($elapsed, 100) / 1000.0;
        if ($body->{remainingMillis} > 0) {
            $body->{remainingMillis} = List::Util::max(0, do { use integer; $body->{remainingMillis} - $elapsed });
        }
        my $ladder = (!($self->{ladders}->isEmpty()) && ($body->{climbing} || $body->{grabLadder} || $body->{climb} != 0)) && $self->nearLadder($layer);
        $body->{climbing} = $ladder && (!($body->{jump}) || $body->{climb} != 0);
        $body->{grabLadder} = 0;
        if ($body->{climbing}) {
            $body->{jump} = 0;
            $body->{canJump} = 1;
            $body->{sustainLeft} = 0.0;
        }
        my $takingOff = ($body->{canJump} || $body->{remainingMillis} > 0) && $body->{jump};
        if ($takingOff) {
            $body->{remainingMillis} = 0;
            $body->{vy} = -$body->{jumpSpeed};
            if ($body->{evaluator}) {
                $body->{flightTime} = 0.0;
                $body->{flightSpeed} = $body->{jumpSpeed};
                $body->{flightSustain} = $body->{sustainDuration};
            }
            $body->{sustainLeft} = $body->{sustainDuration};
            $body->{canJump} = 0;
        }
        $body->{jump} = 0;
        if (!($body->{dashing}) && $body->{move} != 0) {
            $body->{facing} = ($body->{move} < 0 ? -1 : 1);
        }
        if ($body->{dashHeld} && $body->{dashReady} && $body->{maxDuration} > 0.0) {
            $body->{dashReady} = 0;
            $body->{dashing} = 1;
            $body->{dashTime} = 0.0;
            $body->{vx} = $body->{facing} * $body->{dashInitial};
            $body->{vy} = 0.0;
            $body->{remainderY} = 0.0;
        }
        if ($body->{dashing} && ($body->{requestDive} || $body->{dashTime} >= $body->{maxDuration} || (!($body->{dashHeld}) && $body->{dashTime} >= $body->{minDuration}))) {
            $body->{dashing} = 0;
        }
        if (!($body->{dashHeld}) && $body->{grounded} && !($body->{dashing})) {
            $body->{dashReady} = 1;
        }
        $body->{dashHeld} = 0;
        if ($body->{dashing}) {
            $body->{dashTime} += $seconds;
            $body->{vx} = $body->{facing} * java::lang::Object::jfmin($body->{dashMax}, abs($body->{vx}) + $body->{dashAcceleration} * $seconds);
        } elsif ($body->{move} != 0) {
            $body->{vx} = List::Util::max(-$limit, List::Util::min($limit, $body->{vx} + 'Math'->signum($body->{move}) * $acceleration * $seconds));
        } else {
            $body->{vx} = 'Math'->signum($body->{vx}) * java::lang::Object::jfmax(0, abs($body->{vx}) - $deceleration * $seconds);
        }
        $body->{move} = 0;
        if ($body->{requestDive} && $body->{diveLimit} > 0.0) {
            $body->{diving} = 1;
            $body->{remainingMillis} = 0;
            $body->{canJump} = 0;
            $body->{vy} = $body->{diveSpeed};
            $body->{remainderY} = 0.0;
        }
        $body->{requestDive} = 0;
        if (!($body->{jumpHeld}) && $body->{evaluator}) {
            $body->{flightSustain} = java::lang::Object::jfmin($body->{flightTime}, $body->{flightSustain});
        }
        if (!($body->{jumpHeld}) || $body->{vy} >= 0.0 || $body->{dashing} || $body->{diving}) {
            $body->{sustainLeft} = 0.0;
        }
        $body->{jumpHeld} = 0;
        my $sustained = java::lang::Object::jfmin($seconds, $body->{sustainLeft});
        $body->{sustainLeft} -= $sustained;
        $body->{remainderX} += $body->{vx} * $seconds;
        if ($body->{evaluator} && $body->{flightSpeed} > 0.0 && !($body->{diving}) && !($body->{dashing}) && !($body->{climbing})) {
            my $before = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformerTrajectory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformerTrajectory'))->jumpY($body->{flightTime}, $body->{flightSustain}, $body->{flightSpeed}, $body->{gravity}, $body->{maxFall});
            $body->{flightTime} += $seconds;
            my $after = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPlatformerTrajectory'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPlatformerTrajectory'))->jumpY($body->{flightTime}, $body->{flightSustain}, $body->{flightSpeed}, $body->{gravity}, $body->{maxFall});
            $body->{vy} = do { my $jl = ($after - $before); my $jr = $seconds; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            $body->{remainderY} += $after - $before;
        } else {
            $body->{flightSpeed} = 0.0;
            $body->{vy} = ($body->{diving} ? java::lang::Object::jfmin($body->{diveLimit}, $body->{vy} + $body->{diveGravity} * $seconds) : java::lang::Object::jfmin($body->{maxFall}, $body->{vy} + (($body->{dashing} ? $body->{dashGravity} : $body->{gravity})) * ($seconds - $sustained)));
            if ($body->{climbing}) {
                $body->{vy} = $body->{climb} * $limit;
            }
            $body->{remainderY} += $body->{vy} * $seconds;
        }
        $body->{climb} = 0;
        my $dx = java::lang::Object::jd2i($body->{remainderX});
        my $dy = java::lang::Object::jd2i($body->{remainderY});
        $body->{remainderX} -= $dx;
        $body->{remainderY} -= $dy;
        my $x = (((($layer->getXP() + $dx) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((($layer->getYP() + $dy) & 4294967295) ^ 2147483648) - 2147483648);
        my $height = (((($layer->getY2() - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648);
        my $wasGrounded = $body->{grounded};
        $body->{grounded} = 0;
        for my $platforms (@{java::lang::Object::jforeach($self->{surfaces})}) {
            my $fixed = $self->{bounds}->getOrDefault($platforms, $org::allbinary::game::canvas::GDPlatformMotion::WHOLE_OBJECT);
            for (my $i = 0; $i < $platforms->size(); $i++) {
                my $platform = $platforms->get($i);
                if (java::lang::Object::jsame($platform, $layer)
             || $platform->isDestroyed()) {
                    next;
                }
                my $field = !java::lang::Object::jsame($platform->{field}, ($org::allbinary::game::layer::GDMarchingField::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMarchingField', 'EMPTY')))
            ;
                my $grid = !java::lang::Object::jsame($platform->{grid}, ($org::allbinary::game::layer::GDMutableGrid::EMPTY // java::lang::Object::jstatic('org::allbinary::game::layer::GDMutableGrid', 'EMPTY')))
            ;
                my $rectangles = ($field ? $platform->{field}->hitboxes() : ($grid ? $platform->{grid}->{bounds} : $fixed));
                my $whole = scalar(@{$rectangles}) == 0;
                if (($field || $grid) && $whole) {
                    next;
                }
                for (my $r = 0; $r < List::Util::max(4, scalar(@{$rectangles})); $r = (((($r + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
                    my $left = (((((($field ? 0 : $platform->getXP())) + (($whole ? 0 : $rectangles->[$r]))) & 4294967295) ^ 2147483648) - 2147483648);
                    my $right = ($whole ? $platform->getX2() : (((($left + $rectangles->[$r + 2]) & 4294967295) ^ 2147483648) - 2147483648));
                    if ($x >= $right || (((($layer->getX2() + $dx) & 4294967295) ^ 2147483648) - 2147483648) <= $left) {
                        next;
                    }
                    my $top = (((((($field ? 0 : $platform->getYP())) + (($whole ? 0 : $rectangles->[$r + 1]))) & 4294967295) ^ 2147483648) - 2147483648);
                    my $bottom = ($whole ? $platform->getY2() : (((($top + $rectangles->[$r + 3]) & 4294967295) ^ 2147483648) - 2147483648));
                    my $footAtTop = $body->{initialStep} && $body->{footOrigin} && $layer->getYP() == $top;
                    my $startsOnFloor = ($body->{initialStep} || $grid) && !($self->body($platform)->{jumpThrough}) && ($footAtTop || (((($layer->getYP() + int($height / 2)) & 4294967295) ^ 2147483648) - 2147483648) <= $top) && $layer->getY2() > $top;
                    if ($body->{vy} >= 0.0 && ($layer->getY2() <= $top || $startsOnFloor) && (((($y + $height) & 4294967295) ^ 2147483648) - 2147483648) >= $top) {
                        $y = (((($top - $height) & 4294967295) ^ 2147483648) - 2147483648);
                        $body->{flightSpeed} = 0.0;
                        $body->{grounded} = 1;
                        $body->{diving} = 0;
                        $body->{canJump} = 1;
                        $body->{vy} = 0.0;
                        $body->{remainderY} = 0.0;
                    } elsif (!($self->body($platform)->{jumpThrough}) && $body->{vy} < 0.0 && $layer->getYP() >= $bottom && $y <= $bottom) {
                        $y = $bottom;
                        $body->{flightSpeed} = 0.0;
                        $body->{vy} = 0.0;
                        $body->{remainderY} = 0.0;
                    }
                }
            }
        }
        if ($body->{grounded}) {
            $body->{remainingMillis} = 0;
        } elsif ($wasGrounded && !($takingOff) && $body->{graceMillis} >= 0) {
            $body->{canJump} = 0;
            $body->{remainingMillis} = $body->{graceMillis};
        }
        $body->{initialStep} = 0;
        $layer->setPosition($x, $y, $layer->getZP());
        $layer->updateGDObject($elapsed);
}
{
    package org::allbinary::game::canvas::GDPlatformMotion::Body;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{controls} = [(undef) x (0)];
        $self->{vx} = 0.0 unless exists $self->{vx};
        $self->{vy} = 0.0 unless exists $self->{vy};
        $self->{remainderX} = 0.0 unless exists $self->{remainderX};
        $self->{remainderY} = 0.0 unless exists $self->{remainderY};
        $self->{grounded} = 0 unless exists $self->{grounded};
        $self->{footOrigin} = 0 unless exists $self->{footOrigin};
        $self->{graceMillis} = -1;
        $self->{remainingMillis} = 0 unless exists $self->{remainingMillis};
        $self->{initialStep} = 1;
        $self->{paused} = 0 unless exists $self->{paused};
        $self->{canJump} = 1;
        $self->{jump} = 0 unless exists $self->{jump};
        $self->{jumpHeld} = 0 unless exists $self->{jumpHeld};
        $self->{touchJumpHeld} = 0 unless exists $self->{touchJumpHeld};
        $self->{jumpSpeed} = 0.0 unless exists $self->{jumpSpeed};
        $self->{customJumpSpeed} = 0 unless exists $self->{customJumpSpeed};
        $self->{evaluator} = 0 unless exists $self->{evaluator};
        $self->{customSustain} = 0 unless exists $self->{customSustain};
        $self->{gravity} = 1000.0;
        $self->{maxFall} = 700.0;
        $self->{customGravity} = 0 unless exists $self->{customGravity};
        $self->{customMaxFall} = 0 unless exists $self->{customMaxFall};
        $self->{flightTime} = 0.0 unless exists $self->{flightTime};
        $self->{flightSpeed} = 0.0 unless exists $self->{flightSpeed};
        $self->{flightSustain} = 0.0 unless exists $self->{flightSustain};
        $self->{sustainLeft} = 0.0 unless exists $self->{sustainLeft};
        $self->{sustainDuration} = 0.0 unless exists $self->{sustainDuration};
        $self->{diving} = 0 unless exists $self->{diving};
        $self->{requestDive} = 0 unless exists $self->{requestDive};
        $self->{dashHeld} = 0 unless exists $self->{dashHeld};
        $self->{dashing} = 0 unless exists $self->{dashing};
        $self->{dashReady} = 1;
        $self->{facing} = 1;
        $self->{dashTime} = 0.0 unless exists $self->{dashTime};
        $self->{dashInitial} = 0.0 unless exists $self->{dashInitial};
        $self->{dashAcceleration} = 0.0 unless exists $self->{dashAcceleration};
        $self->{dashMax} = 0.0 unless exists $self->{dashMax};
        $self->{dashGravity} = 0.0 unless exists $self->{dashGravity};
        $self->{minDuration} = 0.0 unless exists $self->{minDuration};
        $self->{maxDuration} = 0.0 unless exists $self->{maxDuration};
        $self->{diveSpeed} = 0.0 unless exists $self->{diveSpeed};
        $self->{diveGravity} = 0.0 unless exists $self->{diveGravity};
        $self->{diveLimit} = 0.0 unless exists $self->{diveLimit};
        $self->{move} = 0 unless exists $self->{move};
        $self->{speedLimit} = -1;
        $self->{maxSpeed} = 0.0 unless exists $self->{maxSpeed};
        $self->{ignoreControls} = 0 unless exists $self->{ignoreControls};
        $self->{jumpThrough} = 0 unless exists $self->{jumpThrough};
        $self->{climbing} = 0 unless exists $self->{climbing};
        $self->{grabLadder} = 0 unless exists $self->{grabLadder};
        $self->{climb} = 0 unless exists $self->{climb};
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
use java::util::IdentityHashMap ();
use java::util::WeakHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
use org::allbinary::game::layer::GDMutableGrid ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();
use org::allbinary::game::layer::GDMarchingField ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::canvas::GDPlatformerTrajectory ();

1;

