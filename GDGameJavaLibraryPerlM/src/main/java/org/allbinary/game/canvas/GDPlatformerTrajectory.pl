# Generated Code Do Not Modify

# PlatformerTrajectory uses independent falling and jumping velocities. Positive Y points down. 
package org::allbinary::game::canvas::GDPlatformerTrajectory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub jumpY {
    my ($class, $time, $sustain, $speed, $gravity, $maxFall) = @_;
        if ($gravity <= 0.0) {
            return -$speed * $time;
        }
        my $fallTime = java::lang::Object::jfmin($time, do { my $jl = $maxFall; my $jr = $gravity; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        my $falling = $gravity * $fallTime * $fallTime / 2.0 + $maxFall * ($time - $fallTime);
        my $held = java::lang::Object::jfmin($time, $sustain);
        my $decay = java::lang::Object::jfmin($time - $held, do { my $jl = $speed; my $jr = $gravity; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        return $falling - $speed * ($held + $decay) + $gravity * $decay * $decay / 2.0;
}


sub peakTime {
    my ($class, $sustain, $speed, $gravity, $maxFall) = @_;
        if ($gravity <= 0.0) {
            return 0.0;
        }
        if ($speed <= java::lang::Object::jfmin($maxFall, $gravity * $sustain)) {
            return do { my $jl = $speed; my $jr = $gravity; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        }
        my $peak = ($sustain + do { my $jl = $speed; my $jr = $gravity; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) / 2.0;
        if ($peak <= do { my $jl = $maxFall; my $jr = $gravity; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) {
            return $peak;
        }
        return $sustain + do { my $jl = ($speed - $maxFall); my $jr = $gravity; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
}


sub speedForHeight {
    my ($class, $height, $sustain, $gravity, $maxFall) = @_;
        if ($gravity <= 0.0) {
            return 0.0;
        }
        my $energy = 2.0 * abs($height) * $gravity;
        my $heldSpeed = sqrt($energy);
        my $change = $gravity * $sustain;
        if ($heldSpeed <= java::lang::Object::jfmin($change, $maxFall)) {
            return $heldSpeed;
        }
        my $common = sqrt(2.0 * ($change * $change + $energy));
        if ($common <= 2.0 * $maxFall) {
            return $common - $change;
        }
        return $maxFall - $change + sqrt(java::lang::Object::jfmax(0, $change * $change + $energy - $maxFall * $maxFall));
}


sub crossingTime {
    my ($class, $y, $descending, $sustain, $speed, $gravity, $maxFall) = @_;
        if ($gravity <= 0.0 || $maxFall <= 0.0) {
            return 0.0;
        }
        my $peak = 'org::allbinary::game::canvas::GDPlatformerTrajectory'->peakTime($sustain, $speed, $gravity, $maxFall);
        if ($y <= 'org::allbinary::game::canvas::GDPlatformerTrajectory'->jumpY($peak, $sustain, $speed, $gravity, $maxFall)) {
            return $peak;
        }
        if (!($descending) && $y >= 0.0) {
            return 0.0;
        }
        my $left = ($descending ? $peak : 0);
        my $right = ($descending ? java::lang::Object::jfmax($sustain + do { my $jl = $speed; my $jr = $gravity; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $maxFall; my $jr = $gravity; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) : $peak);
        if ($descending) {
            my $terminalY = 'org::allbinary::game::canvas::GDPlatformerTrajectory'->jumpY($right, $sustain, $speed, $gravity, $maxFall);
            if ($y >= $terminalY) {
                return $right + do { my $jl = ($y - $terminalY); my $jr = $maxFall; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            }
        }
        for (my $i = 0; $i < 48; $i++) {
            my $middle = ($left + $right) / 2.0;
            if (('org::allbinary::game::canvas::GDPlatformerTrajectory'->jumpY($middle, $sustain, $speed, $gravity, $maxFall) < $y) == $descending) {
                $left = $middle;
            } else {
                $right = $middle;
            }
        }
        return ($left + $right) / 2.0;
}

use java::lang::Object ();

1;

