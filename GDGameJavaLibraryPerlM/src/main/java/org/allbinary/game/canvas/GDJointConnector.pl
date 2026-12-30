# Generated Code Do Not Modify

# Converts the JointConnector extension's marker sprites into Physics2 constraints. 
package org::allbinary::game::canvas::GDJointConnector;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

our $ID = "JointID";
our $WELD_FREQUENCY = 30.0;
our $WELD_DAMPING = 1.0;

sub _init_fields {
    my ($self) = @_;
    $self->{joint} = 0 unless exists $self->{joint};
    $self->{distance} = 0.0 unless exists $self->{distance};
    $self->{frequency} = 0.0 unless exists $self->{frequency};
    $self->{damping} = 0.0 unless exists $self->{damping};
    $self->{breakingForce} = 0.0 unless exists $self->{breakingForce};
    $self->{motor} = 0 unless exists $self->{motor};
    $self->{speed} = 0.0 unless exists $self->{speed};
    $self->{torque} = 0.0 unless exists $self->{torque};
    $self->{limits} = 0 unless exists $self->{limits};
    $self->{lower} = 0.0 unless exists $self->{lower};
    $self->{upper} = 0.0 unless exists $self->{upper};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub configure {
    my ($self, $distance, $frequency, $damping, $breakingForce, $motor, $speed, $torque, $limits, $lower, $upper) = @_;
        $self->{distance} = $distance;
        $self->{frequency} = $frequency;
        $self->{damping} = $damping;
        $self->{breakingForce} = $breakingForce;
        $self->{motor} = $motor;
        $self->{speed} = $speed;
        $self->{torque} = $torque;
        $self->{limits} = $limits;
        $self->{lower} = $lower;
        $self->{upper} = $upper;
}


sub contains {
    my ($class, $area, $point) = @_;
        my $angle = (($area->Angle()) * 3.14159265358979 / 180);
        my $cos = cos($angle);
        my $sin = sin($angle);
        my $dx = (((($point->CenterX() - $area->CenterX()) & 4294967295) ^ 2147483648) - 2147483648);
        my $dy = (((($point->CenterY() - $area->CenterY()) & 4294967295) ^ 2147483648) - 2147483648);
        return abs($dx * $cos + $dy * $sin) <= $area->{width} * 0.5 && abs($dy * $cos - $dx * $sin) <= $area->{height} * 0.5;
}


sub number {
    my ($class, $value) = @_;
        return ("" . (java::lang::Object::jdouble_text($value)));
}


# throws Exception
sub create {
    my ($self, $data, $operation, $marker, $first, $second, $commonAnchor) = @_;
        my $a = ($commonAnchor ? $marker->{gdObject} : $first->{gdObject});
        my $b = ($commonAnchor ? $marker->{gdObject} : $second->{gdObject});
        my $x1 = ("" . ($a->CenterX()));
        my $y1 = ("" . ($a->CenterY()));
        my $x2 = ("" . ($b->CenterX()));
        my $y2 = ("" . ($b->CenterY()));
        my $angle = ("" . ((((($second->{gdObject}->Angle() - $first->{gdObject}->Angle()) & 4294967295) ^ 2147483648) - 2147483648)));
        my $args = undef;
        my $type = undef;
        for my $switch_value ($operation) {
            my $switch_start = 4;
                $switch_start = 0 if $switch_value eq "CreateRevoluteJoints";
                $switch_start = 1 if $switch_value eq "CreateWeldJoints";
                $switch_start = 2 if $switch_value eq "CreateDistanceJoints";
                $switch_start = 3 if $switch_value eq "CreateRopeJoints";
            if ($switch_start <= 0) {
                $type = "Physics2::AddRevoluteJointBetweenTwoBodies";
                $args = ["", "", $x1, $y1, "", $x2, $y2, ("" . (($self->{limits} ? "true" : "false"))), $angle, 'org::allbinary::game::canvas::GDJointConnector'->number($self->{lower}), 'org::allbinary::game::canvas::GDJointConnector'->number($self->{upper}), ("" . (($self->{motor} ? "true" : "false"))), 'org::allbinary::game::canvas::GDJointConnector'->number($self->{speed}), 'org::allbinary::game::canvas::GDJointConnector'->number($self->{torque}), "no", ""];
                last;
            }
            if ($switch_start <= 1) {
                $type = "Physics2::AddWeldJoint";
                $args = ["", "", $x1, $y1, "", $x2, $y2, $angle, 'org::allbinary::game::canvas::GDJointConnector'->number($org::allbinary::game::canvas::GDJointConnector::WELD_FREQUENCY), 'org::allbinary::game::canvas::GDJointConnector'->number($org::allbinary::game::canvas::GDJointConnector::WELD_DAMPING), "no", ""];
                last;
            }
            if ($switch_start <= 2) {
                $type = "Physics2::AddDistanceJoint";
                $args = ["", "", $x1, $y1, "", $x2, $y2, 'org::allbinary::game::canvas::GDJointConnector'->number($self->{distance}), 'org::allbinary::game::canvas::GDJointConnector'->number($self->{frequency}), 'org::allbinary::game::canvas::GDJointConnector'->number($self->{damping}), "no", ""];
                last;
            }
            if ($switch_start <= 3) {
                $type = "Physics2::AddRopeJoint";
                $args = ["", "", $x1, $y1, "", $x2, $y2, 'org::allbinary::game::canvas::GDJointConnector'->number($self->{distance}), "no", ""];
                last;
            }
            if ($switch_start <= 4) {
                return 0;
            }
        }
        my $action = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->new($data->{scene}, $data->{game}, [(undef) x (0)], $type, 0, $args);
        return $data->{state}->physics()->connect($type, $first, $second, $action);
}


# throws Exception
sub connect {
    my ($self, $data, $operation, $marker, $bodies) = @_;
        if ($self->{joint} != 0 || $marker->isDestroyed()) {
            return;
        }
        my $common = ($operation eq "CreateWeldJoints") || ($operation eq "CreateRevoluteJoints");
        my $first = $marker;
        for my $candidate (@{java::lang::Object::jforeach($bodies)}) {
            if (java::lang::Object::jsame($candidate, $first)
             || java::lang::Object::jsame($candidate, $marker)
             || $candidate->isDestroyed()) {
                next;
            }
            if (!((($common ? 'org::allbinary::game::canvas::GDJointConnector'->contains($candidate->{gdObject}, $marker->{gdObject}) : 'org::allbinary::game::canvas::GDJointConnector'->contains($marker->{gdObject}, $candidate->{gdObject}))))) {
                next;
            }
            if (java::lang::Object::jsame($first, $marker)
            ) {
                $first = $candidate;
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->link($first, $marker);
            } else {
                $self->{joint} = $self->create($data, $operation, $marker, $first, $candidate, $common);
                if ($self->{joint} != 0) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstruction'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstruction'))->link($candidate, $marker);
                    $data->{variables}->set($marker->{gdObject}, $org::allbinary::game::canvas::GDJointConnector::ID, $self->{joint});
                }
                last;
            }
        }
}


# throws Exception
sub update {
    my ($self, $data, $operation) = @_;
        for my $switch_value ($operation) {
            my $switch_start = 11;
                $switch_start = 0 if $switch_value eq "SetBreakingForce";
                $switch_start = 1 if $switch_value eq "SetEnableMotor";
                $switch_start = 1 if $switch_value eq "SetMotorEnabled";
                $switch_start = 2 if $switch_value eq "SetMotorStrength";
                $switch_start = 3 if $switch_value eq "SetMotorSpeed";
                $switch_start = 4 if $switch_value eq "SetEnableAngleLimits";
                $switch_start = 5 if $switch_value eq "SetClockwiseAngleLimit";
                $switch_start = 6 if $switch_value eq "SetCounterClockwiseAngleLimit";
                $switch_start = 7 if $switch_value eq "SetFrequency";
                $switch_start = 8 if $switch_value eq "SetDampingRatio";
                $switch_start = 9 if $switch_value eq "SetMaxDistance";
                $switch_start = 10 if $switch_value eq "BreakJointIfNeeded";
            if ($switch_start <= 0) {
                $self->{breakingForce} = $data->n(2);
                last;
            }
            if ($switch_start <= 1) {
                $self->{motor} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsJoints'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsJoints'))->enabled($data->p(2));
                last;
            }
            if ($switch_start <= 2) {
                $self->{torque} = $data->n(2);
                last;
            }
            if ($switch_start <= 3) {
                $self->{speed} = $data->n(2);
                last;
            }
            if ($switch_start <= 4) {
                $self->{limits} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsJoints'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsJoints'))->enabled($data->p(2));
                last;
            }
            if ($switch_start <= 5) {
                $self->{upper} = $data->n(2);
                last;
            }
            if ($switch_start <= 6) {
                $self->{lower} = $data->n(2);
                last;
            }
            if ($switch_start <= 7) {
                $self->{frequency} = $data->n(2);
                last;
            }
            if ($switch_start <= 8) {
                $self->{damping} = $data->n(2);
                last;
            }
            if ($switch_start <= 9) {
                $self->{distance} = $data->n(2);
                last;
            }
            if ($switch_start <= 10) {
                if ($self->{joint} > 0 && $data->{state}->physics()->reactionForce($self->{joint}) >= $self->{breakingForce}) {
                    $data->{state}->physics()->remove($self->{joint});
                    $self->{joint} = -1;
                }
                last;
            }
            if ($switch_start <= 11) {
                return 0;
            }
        }
        return 1;
}


# throws Exception
sub execute {
    my ($class, $data, $type, $picked, $index) = @_;
        my $operation = do { my $js = $type; my $jsb = rindex($type, "::") + 2; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
        if ((index($operation, "Create") == 0)) {
            my $bodies = 'java::util::ArrayList'->new();
            $data->collect($data->p(1), $bodies);
            $data->collect($data->p(3), $data->{selection});
            for my $marker (@{java::lang::Object::jforeach($data->{selection})}) {
                $data->{state}->jointConnector($marker)->connect($data, $operation, $marker, $bodies);
            }
            return 1;
        }
        $data->collect($data->p(0), $data->{selection});
        if ($index >= 0) {
            return $index < $data->{selection}->size() && $data->{state}->jointConnector($data->{selection}->get($index))->update($data, $operation);
        }
        for my $marker (@{java::lang::Object::jforeach($picked)}) {
            if (defined($marker) && $data->{selection}->contains($marker)) {
                return $data->{state}->jointConnector($marker)->update($data, $operation);
            }
        }
        for my $marker (@{java::lang::Object::jforeach($data->{selection})}) {
            if (!($data->{state}->jointConnector($marker)->update($data, $operation))) {
                return 0;
            }
        }
        return 1;
}

use java::lang::Object ();
use java::util::ArrayList ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::canvas::GDInstruction ();
# lazy: use org::allbinary::game::canvas::GDPhysicsJoints ();

1;

