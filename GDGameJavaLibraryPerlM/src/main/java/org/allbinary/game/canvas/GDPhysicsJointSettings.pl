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
            for my $switch_value ($property) {
                my $switch_start = 3;
                    $switch_start = 0 if $switch_value eq "DistanceJointDampingRatio";
                    $switch_start = 1 if $switch_value eq "DistanceJointFrequency";
                    $switch_start = 2 if $switch_value eq "DistanceJointLength";
                if ($switch_start <= 0) {
                    return $current->getDampingRatio();
                }
                if ($switch_start <= 1) {
                    return $current->getFrequency();
                }
                if ($switch_start <= 2) {
                    return $current->getLength() * $scale;
                }
                if ($switch_start <= 3) {
                    return 0.0;
                }
            }
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::RevoluteJoint'))) {
            my $current = $joint;
            for my $switch_value ($property) {
                my $switch_start = 10;
                    $switch_start = 0 if $switch_value eq "RevoluteJointReferenceAngle";
                    $switch_start = 1 if $switch_value eq "RevoluteJointAngle";
                    $switch_start = 2 if $switch_value eq "RevoluteJointSpeed";
                    $switch_start = 3 if $switch_value eq "RevoluteJointMinAngle";
                    $switch_start = 4 if $switch_value eq "RevoluteJointMaxAngle";
                    $switch_start = 5 if $switch_value eq "RevoluteJointMaxMotorTorque";
                    $switch_start = 6 if $switch_value eq "RevoluteJointMotorTorque";
                    $switch_start = 7 if $switch_value eq "RevoluteJointMotorSpeed";
                    $switch_start = 8 if $switch_value eq "RevoluteJointMotorEnabled";
                    $switch_start = 9 if $switch_value eq "RevoluteJointLimitsEnabled";
                if ($switch_start <= 0) {
                    return (($current->getReferenceAngle()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 1) {
                    return (($current->getJointAngle()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 2) {
                    return (($current->getJointSpeed()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 3) {
                    return (($current->getLowerLimit()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 4) {
                    return (($current->getUpperLimit()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 5) {
                    return $current->getMaxMotorTorque();
                }
                if ($switch_start <= 6) {
                    return $current->getMotorTorque($inverseDt);
                }
                if ($switch_start <= 7) {
                    return (($current->getMotorSpeed()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 8) {
                    return ($current->isMotorEnabled() ? 1 : 0);
                }
                if ($switch_start <= 9) {
                    return ($current->isLimitEnabled() ? 1 : 0);
                }
                if ($switch_start <= 10) {
                    return 0.0;
                }
            }
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::PrismaticJoint'))) {
            my $current = $joint;
            for my $switch_value ($property) {
                my $switch_start = 11;
                    $switch_start = 0 if $switch_value eq "PrismaticJointAxisAngle";
                    $switch_start = 1 if $switch_value eq "PrismaticJointSpeed";
                    $switch_start = 2 if $switch_value eq "PrismaticJointTranslation";
                    $switch_start = 3 if $switch_value eq "PrismaticJointReferenceAngle";
                    $switch_start = 4 if $switch_value eq "PrismaticJointMinTranslation";
                    $switch_start = 5 if $switch_value eq "PrismaticJointMaxTranslation";
                    $switch_start = 6 if $switch_value eq "PrismaticJointMotorForce";
                    $switch_start = 7 if $switch_value eq "PrismaticJointMotorSpeed";
                    $switch_start = 8 if $switch_value eq "PrismaticJointMaxMotorForce";
                    $switch_start = 9 if $switch_value eq "PrismaticJointMotorEnabled";
                    $switch_start = 10 if $switch_value eq "PrismaticJointLimitsEnabled";
                if ($switch_start <= 0) {
                    return 'org::allbinary::game::canvas::GDPhysicsJointSettings'->axisAngle($current->getLocalAxisA());
                }
                if ($switch_start <= 1) {
                    return $current->getJointSpeed() * $scale;
                }
                if ($switch_start <= 2) {
                    return $current->getJointTranslation() * $scale;
                }
                if ($switch_start <= 3) {
                    return (($current->getReferenceAngle()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 4) {
                    return $current->getLowerLimit() * $scale;
                }
                if ($switch_start <= 5) {
                    return $current->getUpperLimit() * $scale;
                }
                if ($switch_start <= 6) {
                    return $current->getMotorForce($inverseDt);
                }
                if ($switch_start <= 7) {
                    return $current->getMotorSpeed() * $scale;
                }
                if ($switch_start <= 8) {
                    return $current->getMaxMotorForce();
                }
                if ($switch_start <= 9) {
                    return ($current->isMotorEnabled() ? 1 : 0);
                }
                if ($switch_start <= 10) {
                    return ($current->isLimitEnabled() ? 1 : 0);
                }
                if ($switch_start <= 11) {
                    return 0.0;
                }
            }
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::PulleyJoint'))) {
            my $current = $joint;
            for my $switch_value ($property) {
                my $switch_start = 7;
                    $switch_start = 0 if $switch_value eq "PulleyJointFirstLength";
                    $switch_start = 1 if $switch_value eq "PulleyJointSecondLength";
                    $switch_start = 2 if $switch_value eq "PulleyJointFirstGroundAnchorX";
                    $switch_start = 3 if $switch_value eq "PulleyJointFirstGroundAnchorY";
                    $switch_start = 4 if $switch_value eq "PulleyJointSecondGroundAnchorX";
                    $switch_start = 5 if $switch_value eq "PulleyJointSecondGroundAnchorY";
                    $switch_start = 6 if $switch_value eq "PulleyJointRatio";
                if ($switch_start <= 0) {
                    return $current->getLengthA() * $scale;
                }
                if ($switch_start <= 1) {
                    return $current->getLengthB() * $scale;
                }
                if ($switch_start <= 2) {
                    return $current->getGroundAnchorA()->{x} * $scale;
                }
                if ($switch_start <= 3) {
                    return $current->getGroundAnchorA()->{y} * $scale;
                }
                if ($switch_start <= 4) {
                    return $current->getGroundAnchorB()->{x} * $scale;
                }
                if ($switch_start <= 5) {
                    return $current->getGroundAnchorB()->{y} * $scale;
                }
                if ($switch_start <= 6) {
                    return $current->getRatio();
                }
                if ($switch_start <= 7) {
                    return 0.0;
                }
            }
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::GearJoint'))) {
            my $current = $joint;
            for my $switch_value ($property) {
                my $switch_start = 3;
                    $switch_start = 0 if $switch_value eq "GearJointRatio";
                    $switch_start = 1 if $switch_value eq "GearJointFirstJoint";
                    $switch_start = 2 if $switch_value eq "GearJointSecondJoint";
                if ($switch_start <= 0) {
                    return $current->getRatio();
                }
                if ($switch_start <= 1) {
                    return 'org::allbinary::game::canvas::GDPhysicsJointSettings'->id($joints, $current->getJoint1());
                }
                if ($switch_start <= 2) {
                    return 'org::allbinary::game::canvas::GDPhysicsJointSettings'->id($joints, $current->getJoint2());
                }
                if ($switch_start <= 3) {
                    return 0.0;
                }
            }
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::MouseJoint'))) {
            my $current = $joint;
            for my $switch_value ($property) {
                my $switch_start = 5;
                    $switch_start = 0 if $switch_value eq "MouseJointTargetX";
                    $switch_start = 1 if $switch_value eq "MouseJointTargetY";
                    $switch_start = 2 if $switch_value eq "MouseJointMaxForce";
                    $switch_start = 3 if $switch_value eq "MouseJointFrequency";
                    $switch_start = 4 if $switch_value eq "MouseJointDampingRatio";
                if ($switch_start <= 0) {
                    return $current->getTarget()->{x} * $scale;
                }
                if ($switch_start <= 1) {
                    return $current->getTarget()->{y} * $scale;
                }
                if ($switch_start <= 2) {
                    return $current->getMaxForce();
                }
                if ($switch_start <= 3) {
                    return $current->getFrequency();
                }
                if ($switch_start <= 4) {
                    return $current->getDampingRatio();
                }
                if ($switch_start <= 5) {
                    return 0.0;
                }
            }
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::WheelJoint'))) {
            my $current = $joint;
            for my $switch_value ($property) {
                my $switch_start = 9;
                    $switch_start = 0 if $switch_value eq "WheelJointAxisAngle";
                    $switch_start = 1 if $switch_value eq "WheelJointTranslation";
                    $switch_start = 2 if $switch_value eq "WheelJointSpeed";
                    $switch_start = 3 if $switch_value eq "WheelJointMaxMotorTorque";
                    $switch_start = 4 if $switch_value eq "WheelJointMotorTorque";
                    $switch_start = 5 if $switch_value eq "WheelJointMotorSpeed";
                    $switch_start = 6 if $switch_value eq "WheelJointFrequency";
                    $switch_start = 7 if $switch_value eq "WheelJointDampingRatio";
                    $switch_start = 8 if $switch_value eq "WheelJointMotorEnabled";
                if ($switch_start <= 0) {
                    return 'org::allbinary::game::canvas::GDPhysicsJointSettings'->axisAngle($current->getLocalAxisA());
                }
                if ($switch_start <= 1) {
                    return $current->getJointTranslation() * $scale;
                }
                if ($switch_start <= 2) {
                    return (($current->getJointSpeed()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 3) {
                    return $current->getMaxMotorTorque();
                }
                if ($switch_start <= 4) {
                    return $current->getMotorTorque($inverseDt);
                }
                if ($switch_start <= 5) {
                    return (($current->getMotorSpeed()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 6) {
                    return $current->getSpringFrequencyHz();
                }
                if ($switch_start <= 7) {
                    return $current->getSpringDampingRatio();
                }
                if ($switch_start <= 8) {
                    return ($current->isMotorEnabled() ? 1 : 0);
                }
                if ($switch_start <= 9) {
                    return 0.0;
                }
            }
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::FrictionJoint'))) {
            my $current = $joint;
            for my $switch_value ($property) {
                my $switch_start = 2;
                    $switch_start = 0 if $switch_value eq "FrictionJointMaxForce";
                    $switch_start = 1 if $switch_value eq "FrictionJointMaxTorque";
                if ($switch_start <= 0) {
                    return $current->getMaxForce();
                }
                if ($switch_start <= 1) {
                    return $current->getMaxTorque();
                }
                if ($switch_start <= 2) {
                    return 0.0;
                }
            }
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::RopeJoint'))) {
            my $current = $joint;
            for my $switch_value ($property) {
                my $switch_start = 1;
                    $switch_start = 0 if $switch_value eq "RopeJointMaxLength";
                if ($switch_start <= 0) {
                    return $current->getMaxLength() * $scale;
                }
                if ($switch_start <= 1) {
                    return 0.0;
                }
            }
        }
        if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::WeldJoint'))) {
            my $current = $joint;
            for my $switch_value ($property) {
                my $switch_start = 3;
                    $switch_start = 0 if $switch_value eq "WeldJointReferenceAngle";
                    $switch_start = 1 if $switch_value eq "WeldJointFrequency";
                    $switch_start = 2 if $switch_value eq "WeldJointDampingRatio";
                if ($switch_start <= 0) {
                    return (($current->getReferenceAngle()) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 1) {
                    return $current->getFrequency();
                }
                if ($switch_start <= 2) {
                    return $current->getDampingRatio();
                }
                if ($switch_start <= 3) {
                    return 0.0;
                }
            }
        }
        return 0.0;
}


sub update {
    my ($class, $joint, $property, $value, $scale) = @_;
        if (!('Double'->isFinite($value))) {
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

