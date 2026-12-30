# Generated Code Do Not Modify

# Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
package org::allbinary::game::canvas::GDPhysicsJointSettings;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub axisAngle {
    my ($class, $axis) = @_;
        return ((atan2($axis->{y}, $axis->{x})) * 180 / 3.14159265358979);
}


sub id {
    my ($class, $joints, $joint) = @_;
        for my $key (@{java::lang::Object::jforeach($joints->keySet())}) {
            if (java::lang::Object::jsame($joint, $joints->get($key))
            ) {
                return $key;
            }
        }
        return 0;
}


sub read {
    my ($class, $joints, $joint, $property, $scale, $inverseDt) = @_;
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::DistanceJoint'))) {
            my $current = $joint;
            if (("DistanceJointDampingRatio" eq ($property // "\x{110000}"))) {
                return $current->getDampingRatio();
            }
            if (("DistanceJointFrequency" eq ($property // "\x{110000}"))) {
                return $current->getFrequency();
            }
            if (("DistanceJointLength" eq ($property // "\x{110000}"))) {
                return $current->getLength() * $scale;
            }
            return 0.0;
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::RevoluteJoint'))) {
            my $current = $joint;
            if (("RevoluteJointReferenceAngle" eq ($property // "\x{110000}"))) {
                return (($current->getReferenceAngle()) * 180 / 3.14159265358979);
            }
            if (("RevoluteJointAngle" eq ($property // "\x{110000}"))) {
                return (($current->getJointAngle()) * 180 / 3.14159265358979);
            }
            if (("RevoluteJointSpeed" eq ($property // "\x{110000}"))) {
                return (($current->getJointSpeed()) * 180 / 3.14159265358979);
            }
            if (("RevoluteJointMinAngle" eq ($property // "\x{110000}"))) {
                return (($current->getLowerLimit()) * 180 / 3.14159265358979);
            }
            if (("RevoluteJointMaxAngle" eq ($property // "\x{110000}"))) {
                return (($current->getUpperLimit()) * 180 / 3.14159265358979);
            }
            if (("RevoluteJointMaxMotorTorque" eq ($property // "\x{110000}"))) {
                return $current->getMaxMotorTorque();
            }
            if (("RevoluteJointMotorTorque" eq ($property // "\x{110000}"))) {
                return $current->getMotorTorque($inverseDt);
            }
            if (("RevoluteJointMotorSpeed" eq ($property // "\x{110000}"))) {
                return (($current->getMotorSpeed()) * 180 / 3.14159265358979);
            }
            if (("RevoluteJointMotorEnabled" eq ($property // "\x{110000}"))) {
                return ($current->isMotorEnabled() ? 1 : 0);
            }
            if (("RevoluteJointLimitsEnabled" eq ($property // "\x{110000}"))) {
                return ($current->isLimitEnabled() ? 1 : 0);
            }
            return 0.0;
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::PrismaticJoint'))) {
            my $current = $joint;
            if (("PrismaticJointAxisAngle" eq ($property // "\x{110000}"))) {
                return 'org::allbinary::game::canvas::GDPhysicsJointSettings'->axisAngle($current->getLocalAxisA());
            }
            if (("PrismaticJointSpeed" eq ($property // "\x{110000}"))) {
                return $current->getJointSpeed() * $scale;
            }
            if (("PrismaticJointTranslation" eq ($property // "\x{110000}"))) {
                return $current->getJointTranslation() * $scale;
            }
            if (("PrismaticJointReferenceAngle" eq ($property // "\x{110000}"))) {
                return (($current->getReferenceAngle()) * 180 / 3.14159265358979);
            }
            if (("PrismaticJointMinTranslation" eq ($property // "\x{110000}"))) {
                return $current->getLowerLimit() * $scale;
            }
            if (("PrismaticJointMaxTranslation" eq ($property // "\x{110000}"))) {
                return $current->getUpperLimit() * $scale;
            }
            if (("PrismaticJointMotorForce" eq ($property // "\x{110000}"))) {
                return $current->getMotorForce($inverseDt);
            }
            if (("PrismaticJointMotorSpeed" eq ($property // "\x{110000}"))) {
                return $current->getMotorSpeed() * $scale;
            }
            if (("PrismaticJointMaxMotorForce" eq ($property // "\x{110000}"))) {
                return $current->getMaxMotorForce();
            }
            if (("PrismaticJointMotorEnabled" eq ($property // "\x{110000}"))) {
                return ($current->isMotorEnabled() ? 1 : 0);
            }
            if (("PrismaticJointLimitsEnabled" eq ($property // "\x{110000}"))) {
                return ($current->isLimitEnabled() ? 1 : 0);
            }
            return 0.0;
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::PulleyJoint'))) {
            my $current = $joint;
            if (("PulleyJointFirstLength" eq ($property // "\x{110000}"))) {
                return $current->getLengthA() * $scale;
            }
            if (("PulleyJointSecondLength" eq ($property // "\x{110000}"))) {
                return $current->getLengthB() * $scale;
            }
            if (("PulleyJointFirstGroundAnchorX" eq ($property // "\x{110000}"))) {
                return $current->getGroundAnchorA()->{x} * $scale;
            }
            if (("PulleyJointFirstGroundAnchorY" eq ($property // "\x{110000}"))) {
                return $current->getGroundAnchorA()->{y} * $scale;
            }
            if (("PulleyJointSecondGroundAnchorX" eq ($property // "\x{110000}"))) {
                return $current->getGroundAnchorB()->{x} * $scale;
            }
            if (("PulleyJointSecondGroundAnchorY" eq ($property // "\x{110000}"))) {
                return $current->getGroundAnchorB()->{y} * $scale;
            }
            if (("PulleyJointRatio" eq ($property // "\x{110000}"))) {
                return $current->getRatio();
            }
            return 0.0;
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::GearJoint'))) {
            my $current = $joint;
            if (("GearJointRatio" eq ($property // "\x{110000}"))) {
                return $current->getRatio();
            }
            if (("GearJointFirstJoint" eq ($property // "\x{110000}"))) {
                return 'org::allbinary::game::canvas::GDPhysicsJointSettings'->id($joints, $current->getJoint1());
            }
            if (("GearJointSecondJoint" eq ($property // "\x{110000}"))) {
                return 'org::allbinary::game::canvas::GDPhysicsJointSettings'->id($joints, $current->getJoint2());
            }
            return 0.0;
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::MouseJoint'))) {
            my $current = $joint;
            if (("MouseJointTargetX" eq ($property // "\x{110000}"))) {
                return $current->getTarget()->{x} * $scale;
            }
            if (("MouseJointTargetY" eq ($property // "\x{110000}"))) {
                return $current->getTarget()->{y} * $scale;
            }
            if (("MouseJointMaxForce" eq ($property // "\x{110000}"))) {
                return $current->getMaxForce();
            }
            if (("MouseJointFrequency" eq ($property // "\x{110000}"))) {
                return $current->getFrequency();
            }
            if (("MouseJointDampingRatio" eq ($property // "\x{110000}"))) {
                return $current->getDampingRatio();
            }
            return 0.0;
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::WheelJoint'))) {
            my $current = $joint;
            if (("WheelJointAxisAngle" eq ($property // "\x{110000}"))) {
                return 'org::allbinary::game::canvas::GDPhysicsJointSettings'->axisAngle($current->getLocalAxisA());
            }
            if (("WheelJointTranslation" eq ($property // "\x{110000}"))) {
                return $current->getJointTranslation() * $scale;
            }
            if (("WheelJointSpeed" eq ($property // "\x{110000}"))) {
                return (($current->getJointSpeed()) * 180 / 3.14159265358979);
            }
            if (("WheelJointMaxMotorTorque" eq ($property // "\x{110000}"))) {
                return $current->getMaxMotorTorque();
            }
            if (("WheelJointMotorTorque" eq ($property // "\x{110000}"))) {
                return $current->getMotorTorque($inverseDt);
            }
            if (("WheelJointMotorSpeed" eq ($property // "\x{110000}"))) {
                return (($current->getMotorSpeed()) * 180 / 3.14159265358979);
            }
            if (("WheelJointFrequency" eq ($property // "\x{110000}"))) {
                return $current->getSpringFrequencyHz();
            }
            if (("WheelJointDampingRatio" eq ($property // "\x{110000}"))) {
                return $current->getSpringDampingRatio();
            }
            if (("WheelJointMotorEnabled" eq ($property // "\x{110000}"))) {
                return ($current->isMotorEnabled() ? 1 : 0);
            }
            return 0.0;
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::FrictionJoint'))) {
            my $current = $joint;
            if (("FrictionJointMaxForce" eq ($property // "\x{110000}"))) {
                return $current->getMaxForce();
            }
            if (("FrictionJointMaxTorque" eq ($property // "\x{110000}"))) {
                return $current->getMaxTorque();
            }
            return 0.0;
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::RopeJoint'))) {
            my $current = $joint;
            if (("RopeJointMaxLength" eq ($property // "\x{110000}"))) {
                return $current->getMaxLength() * $scale;
            }
            return 0.0;
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::WeldJoint'))) {
            my $current = $joint;
            if (("WeldJointReferenceAngle" eq ($property // "\x{110000}"))) {
                return (($current->getReferenceAngle()) * 180 / 3.14159265358979);
            }
            if (("WeldJointFrequency" eq ($property // "\x{110000}"))) {
                return $current->getFrequency();
            }
            if (("WeldJointDampingRatio" eq ($property // "\x{110000}"))) {
                return $current->getDampingRatio();
            }
            return 0.0;
        }
        return 0.0;
}


sub update {
    my ($class, $joint, $property, $value, $scale) = @_;
        if (($value != $value) || 'Double'->isInfinite($value)) {
            return;
        }
        my $v = $value;
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::DistanceJoint'))) {
            my $target = $joint;
            if (($property eq "DistanceJointLength") && $v > 0.0) {
                $target->setLength(do { my $jl = $v; my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            } elsif (($property eq "DistanceJointFrequency") && $v >= 0.0) {
                $target->setFrequency($v);
            } elsif (($property eq "DistanceJointDampingRatio") && $v >= 0.0) {
                $target->setDampingRatio($v);
            }
        } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::RevoluteJoint'))) {
            my $target = $joint;
            if (($property eq "RevoluteJointMaxMotorTorque") && $v >= 0.0) {
                $target->setMaxMotorTorque($v);
            } elsif (($property eq "RevoluteJointMotorSpeed")) {
                $target->setMotorSpeed((($value) * 3.14159265358979 / 180));
            }
        } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::PrismaticJoint'))) {
            my $target = $joint;
            if (($property eq "PrismaticJointMaxMotorForce") && $v >= 0.0) {
                $target->setMaxMotorForce($v);
            } elsif (($property eq "PrismaticJointMotorSpeed")) {
                $target->setMotorSpeed(do { my $jl = $v; my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            }
        } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::MouseJoint'))) {
            my $target = $joint;
            if (($property eq "MouseJointFrequency") && $v >= 0.0) {
                $target->setFrequency($v);
            } elsif (($property eq "MouseJointDampingRatio") && $v >= 0.0) {
                $target->setDampingRatio($v);
            } elsif (($property eq "MouseJointMaxForce") && $v >= 0.0) {
                $target->setMaxForce($v);
            }
        } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::WheelJoint'))) {
            my $target = $joint;
            if (($property eq "WheelJointFrequency") && $v >= 0.0) {
                $target->setSpringFrequencyHz($v);
            } elsif (($property eq "WheelJointDampingRatio") && $v >= 0.0) {
                $target->setSpringDampingRatio($v);
            } elsif (($property eq "WheelJointMaxMotorTorque") && $v >= 0.0) {
                $target->setMaxMotorTorque($v);
            } elsif (($property eq "WheelJointMotorSpeed")) {
                $target->setMotorSpeed((($value) * 3.14159265358979 / 180));
            }
        } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::WeldJoint'))) {
            my $target = $joint;
            if (($property eq "WeldJointFrequency") && $v >= 0.0) {
                $target->setFrequency($v);
            } elsif (($property eq "WeldJointDampingRatio") && $v >= 0.0) {
                $target->setDampingRatio($v);
            }
        } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::FrictionJoint'))) {
            my $target = $joint;
            if (($property eq "FrictionJointMaxTorque") && $v >= 0.0) {
                $target->setMaxTorque($v);
            } elsif (($property eq "FrictionJointMaxForce") && $v >= 0.0) {
                $target->setMaxForce($v);
            }
        } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::GearJoint')) && ($property eq "GearJointRatio")) {
            ($joint)->setRatio($v);
        } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::RopeJoint')) && ($property eq "RopeJointMaxLength") && $v > 0.0) {
            ($joint)->setMaxLength(do { my $jl = $v; my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        }
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::jbox2d::common::Vec2 ();
# lazy: use org::jbox2d::dynamics::joints::Joint ();
# lazy: use org::jbox2d::dynamics::joints::DistanceJoint ();
# lazy: use org::jbox2d::dynamics::joints::FrictionJoint ();
# lazy: use org::jbox2d::dynamics::joints::GearJoint ();
# lazy: use org::jbox2d::dynamics::joints::MouseJoint ();
# lazy: use org::jbox2d::dynamics::joints::PrismaticJoint ();
# lazy: use org::jbox2d::dynamics::joints::PulleyJoint ();
# lazy: use org::jbox2d::dynamics::joints::RevoluteJoint ();
# lazy: use org::jbox2d::dynamics::joints::RopeJoint ();
# lazy: use org::jbox2d::dynamics::joints::WeldJoint ();
# lazy: use org::jbox2d::dynamics::joints::WheelJoint ();

1;

