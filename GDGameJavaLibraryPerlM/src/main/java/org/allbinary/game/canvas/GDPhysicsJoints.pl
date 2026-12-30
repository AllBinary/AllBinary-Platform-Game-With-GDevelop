# Generated Code Do Not Modify

# Build a constraint from the two independent world-space anchors supplied by Physics2. 
package org::allbinary::game::canvas::GDPhysicsJoints;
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


sub enabled {
    my ($class, $value) = @_;
        return (lc("yes") eq lc($value)) || ("1" eq ($value // "\x{110000}")) || (lc($value) eq 'true' ? 1 : 0);
}


sub angle {
    my ($class, $degrees) = @_;
        return (($degrees) * 3.14159265358979 / 180);
}


sub axis {
    my ($class, $owner, $degrees) = @_;
        my $angle = (($degrees) * 3.14159265358979 / 180) - $owner->getAngle();
        return ($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->of(cos($angle), sin($angle));
}


# throws Exception
sub position {
    my ($class, $action, $index, $scale) = @_;
        return ($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->of(do { my $jl = $action->n($index); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $action->n((((($index + 1) & 4294967295) ^ 2147483648) - 2147483648)); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
}


# throws Exception
sub create {
    my ($class, $type, $a, $b, $data, $scale) = @_;
        my $first = 'org::allbinary::game::canvas::GDPhysicsJoints'->position($data, 2, $scale);
        my $second = 'org::allbinary::game::canvas::GDPhysicsJoints'->position($data, 5, $scale);
        my $localA = $a->getLocalPoint($first);
        my $localB = $b->getLocalPoint($second);
        my $result = undef;
        if (("Physics2::AddDistanceJoint" eq ($type // "\x{110000}"))) {
            my $distance = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::DistanceJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::DistanceJointDef'))->new();
            $distance->initialize($a, $b, $first, $second);
            if ($data->n(7) > 0.0) {
                $distance->{length} = java::lang::Object::jd2i(do { my $jl = $data->n(7); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            }
            $distance->{frequencyHz} = java::lang::Object::jfmax(0, $data->n(8));
            $distance->{dampingRatio} = (length($data->p(9)) == 0 ? 1 : java::lang::Object::jfmax(0, $data->n(9)));
            $result = $distance;
        } elsif (("Physics2::AddRevoluteJointBetweenTwoBodies" eq ($type // "\x{110000}"))) {
            my $pivot = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::RevoluteJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::RevoluteJointDef'))->new();
            $pivot->{localAnchorA}->set($localA);
            $pivot->{localAnchorB}->set($localB);
            $pivot->{enableLimit} = 'org::allbinary::game::canvas::GDPhysicsJoints'->enabled($data->p(7));
            $pivot->{referenceAngle} = 'org::allbinary::game::canvas::GDPhysicsJoints'->angle($data->n(8));
            $pivot->{lowerAngle} = 'org::allbinary::game::canvas::GDPhysicsJoints'->angle($data->n(9));
            $pivot->{upperAngle} = 'org::allbinary::game::canvas::GDPhysicsJoints'->angle($data->n(10));
            $pivot->{enableMotor} = 'org::allbinary::game::canvas::GDPhysicsJoints'->enabled($data->p(11));
            $pivot->{motorSpeed} = 'org::allbinary::game::canvas::GDPhysicsJoints'->angle($data->n(12));
            $pivot->{maxMotorTorque} = java::lang::Object::jfmax(0, $data->n(13));
            $result = $pivot;
        } elsif (("Physics2::AddPrismaticJoint" eq ($type // "\x{110000}"))) {
            my $slider = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::PrismaticJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::PrismaticJointDef'))->new();
            $slider->{localAnchorA}->set($localA);
            $slider->{localAnchorB}->set($localB);
            $slider->{localAxisA}->set('org::allbinary::game::canvas::GDPhysicsJoints'->axis($a, $data->n(7)));
            $slider->{referenceAngle} = 'org::allbinary::game::canvas::GDPhysicsJoints'->angle($data->n(8));
            $slider->{enableLimit} = 'org::allbinary::game::canvas::GDPhysicsJoints'->enabled($data->p(9));
            $slider->{lowerTranslation} = do { my $jl = $data->n(10); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            $slider->{upperTranslation} = do { my $jl = $data->n(11); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            $slider->{enableMotor} = 'org::allbinary::game::canvas::GDPhysicsJoints'->enabled($data->p(12));
            $slider->{motorSpeed} = do { my $jl = $data->n(13); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            $slider->{maxMotorForce} = java::lang::Object::jfmax(0, $data->n(14));
            $result = $slider;
        } elsif (("Physics2::AddPulleyJoint" eq ($type // "\x{110000}"))) {
            my $pulley = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::PulleyJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::PulleyJointDef'))->new();
            my $ratio = $data->n(13);
            $pulley->initialize($a, $b, 'org::allbinary::game::canvas::GDPhysicsJoints'->position($data, 7, $scale), 'org::allbinary::game::canvas::GDPhysicsJoints'->position($data, 9, $scale), $first, $second, ($ratio > 0.0 ? $ratio : 1));
            if ($data->n(11) > 0.0) {
                $pulley->{lengthA} = do { my $jl = $data->n(11); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            }
            if ($data->n(12) > 0.0) {
                $pulley->{lengthB} = do { my $jl = $data->n(12); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            }
            $result = $pulley;
        } elsif (("Physics2::AddWheelJoint" eq ($type // "\x{110000}"))) {
            my $wheel = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::WheelJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::WheelJointDef'))->new();
            $wheel->{localAnchorA}->set($localA);
            $wheel->{localAnchorB}->set($localB);
            $wheel->{localAxisA}->set('org::allbinary::game::canvas::GDPhysicsJoints'->axis($a, $data->n(7)));
            $wheel->{frequencyHz} = ($data->n(8) > 0.0 ? $data->n(8) : 1);
            $wheel->{dampingRatio} = java::lang::Object::jfmax(0, $data->n(9));
            $wheel->{enableMotor} = 'org::allbinary::game::canvas::GDPhysicsJoints'->enabled($data->p(10));
            $wheel->{motorSpeed} = 'org::allbinary::game::canvas::GDPhysicsJoints'->angle($data->n(11));
            $wheel->{maxMotorTorque} = java::lang::Object::jfmax(0, $data->n(12));
            $result = $wheel;
        } elsif (("Physics2::AddWeldJoint" eq ($type // "\x{110000}"))) {
            my $weld = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::WeldJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::WeldJointDef'))->new();
            $weld->{localAnchorA}->set($localA);
            $weld->{localAnchorB}->set($localB);
            $weld->{referenceAngle} = 'org::allbinary::game::canvas::GDPhysicsJoints'->angle($data->n(7));
            $weld->{frequencyHz} = ($data->n(8) > 0.0 ? $data->n(8) : 1);
            $weld->{dampingRatio} = java::lang::Object::jfmax(0, $data->n(9));
            $result = $weld;
        } elsif (("Physics2::AddRopeJoint" eq ($type // "\x{110000}"))) {
            my $rope = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::RopeJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::RopeJointDef'))->new();
            $rope->{localAnchorA}->set($localA);
            $rope->{localAnchorB}->set($localB);
            $rope->{maxLength} = ($data->n(7) > 0.0 ? do { my $jl = $data->n(7); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } : java::lang::Object::jstring_call($second->sub($first), 'length'));
            $result = $rope;
        } elsif (("Physics2::AddFrictionJoint" eq ($type // "\x{110000}"))) {
            my $friction = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::FrictionJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::FrictionJointDef'))->new();
            $friction->{localAnchorA}->set($localA);
            $friction->{localAnchorB}->set($localB);
            $friction->{maxForce} = java::lang::Object::jfmax(0, $data->n(7));
            $friction->{maxTorque} = java::lang::Object::jfmax(0, $data->n(8));
            $result = $friction;
        } else {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $type);
        }
        $result->{bodyA} = $a;
        $result->{bodyB} = $b;
        $result->{collideConnected} = 'org::allbinary::game::canvas::GDPhysicsJoints'->enabled($data->p((((($data->parameterCount() - 2) & 4294967295) ^ 2147483648) - 2147483648)));
        return $result;
}

use java::lang::Object ();
# lazy: use org::jbox2d::common::Vec2 ();
# lazy: use org::jbox2d::dynamics::Body ();
# lazy: use org::jbox2d::dynamics::joints::DistanceJointDef ();
# lazy: use org::jbox2d::dynamics::joints::FrictionJointDef ();
# lazy: use org::jbox2d::dynamics::joints::JointDef ();
# lazy: use org::jbox2d::dynamics::joints::PrismaticJointDef ();
# lazy: use org::jbox2d::dynamics::joints::PulleyJointDef ();
# lazy: use org::jbox2d::dynamics::joints::RevoluteJointDef ();
# lazy: use org::jbox2d::dynamics::joints::RopeJointDef ();
# lazy: use org::jbox2d::dynamics::joints::WeldJointDef ();
# lazy: use org::jbox2d::dynamics::joints::WheelJointDef ();

1;

