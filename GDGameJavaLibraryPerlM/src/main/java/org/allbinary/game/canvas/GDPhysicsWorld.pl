# Generated Code Do Not Modify

# One Box2D world per active scene. Only layouts with Physics2 request this class. 
package org::allbinary::game::canvas::GDPhysicsWorld;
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
    $self->{pool} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsPool'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsPool'))->new();
    $self->{world} = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::World'} // java::lang::Object::jload('org::jbox2d::dynamics::World'))->new(($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new(0, 9.8), $self->{pool});
    $self->{fixed} = $self->{world}->createBody(($java::lang::Object::jloaded{'org::jbox2d::dynamics::BodyDef'} // java::lang::Object::jload('org::jbox2d::dynamics::BodyDef'))->new());
    $self->{bodies} = 'java::util::IdentityHashMap'->new();
    $self->{contactQueries} = 'java::util::ArrayList'->new();
    $self->{joints} = 'java::util::HashMap'->new();
    $self->{cameraTargets} = 'java::util::HashMap'->new();
    $self->{templates} = 'java::util::HashMap'->new();
    $self->{sequence} = 0 unless exists $self->{sequence};
    $self->{scale} = 100.0;
    $self->{rate} = 1.0;
    $self->{frame} = 0 unless exists $self->{frame};
    $self->{drives} = 'java::util::IdentityHashMap'->new();
    $self->{inverseStep} = 60.0;
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub followCamera {
    my ($self, $name, $layer) = @_;
        $self->{cameraTargets}->put($name, $layer);
}


sub timeScale_j0 {
    my ($self) = @_;
        return $self->{rate};
}


sub timeScale_j1 {
    my ($self, $rate) = @_;
        if ($rate >= 0.0) {
            $self->{rate} = $rate;
        }
}

sub timeScale {
    my ($invocant, @arguments) = @_;
    return timeScale_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return timeScale_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method timeScale takes " . scalar(@arguments) . " arguments";
}


sub gravity {
    my ($self, $x, $y) = @_;
        $self->{world}->setGravity(($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new($x, $y));
        for my $entry (@{java::lang::Object::jforeach($self->{bodies}->values())}) {
            $entry->{body}->setAwake(1);
        }
}


sub ready {
    my ($self) = @_;
        return $self->{frame} > 0;
}


sub restorePlacement {
    my ($self, $layer) = @_;
        if (!($self->{bodies}->containsKey($layer))) {
            return;
        }
        my $entry = $self->{bodies}->get($layer);
        my $anyType = $layer->{gdObject};
        $entry->{x} = $anyType->X();
        $entry->{y} = $anyType->Y();
        $entry->{angle} = $anyType->Angle();
        $entry->{body}->setTransform($self->center($anyType), (($entry->{angle}) * 3.14159265358979 / 180));
        $entry->{body}->setLinearVelocity(($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new());
        $entry->{body}->setAngularVelocity(0);
        $entry->{body}->setAwake(1);
}


sub begin {
    my ($self, $scale, $gravityX, $gravityY) = @_;
        $self->{cameraTargets}->clear();
        if ($self->{frame} == 0) {
            $self->{scale} = ($scale > 0.0 ? $scale : 100);
            $self->{world}->setGravity(($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new($gravityX, $gravityY));
            $self->{world}->setAutoClearForces(0);
        }
        (++$self->{frame} > 2147483647 && ($self->{frame} = -2147483648));
}


# throws Exception
sub bind {
    my ($self, $layers, $name, $bodyType, $shape, $width, $height, $offsetX, $offsetY, $density, $friction, $restitution, $gravityScale, $linearDamping, $angularDamping, $fixedRotation, $bullet, $canSleep, $category, $mask, $draggable, $button, $force, $frequency, $damping) = @_;
        if (!($self->{templates}->containsKey($name))) {
            my $config = 'org::allbinary::game::canvas::Config'->new();
            do { my $jo = $config->{body}; $jo->{type} = (("Static" eq ($bodyType // "\x{110000}")) ? ($org::jbox2d::dynamics::BodyType::STATIC // java::lang::Object::jstatic('org::jbox2d::dynamics::BodyType', 'STATIC')) : (("Kinematic" eq ($bodyType // "\x{110000}")) ? ($org::jbox2d::dynamics::BodyType::KINEMATIC // java::lang::Object::jstatic('org::jbox2d::dynamics::BodyType', 'KINEMATIC')) : ($org::jbox2d::dynamics::BodyType::DYNAMIC // java::lang::Object::jstatic('org::jbox2d::dynamics::BodyType', 'DYNAMIC')))) };
            $config->{body}->{bullet} = $bullet;
            $config->{body}->{fixedRotation} = $fixedRotation;
            $config->{body}->{allowSleep} = $canSleep;
            $config->{body}->{gravityScale} = $gravityScale;
            $config->{body}->{linearDamping} = $linearDamping;
            $config->{body}->{angularDamping} = $angularDamping;
            $config->{fixture}->{filter}->{categoryBits} = $category;
            $config->{fixture}->{filter}->{maskBits} = $mask;
            do { my $jo = $config->{fixture}; $jo->{density} = java::lang::Object::jfmax(0, $density) };
            do { my $jo = $config->{fixture}; $jo->{friction} = java::lang::Object::jfmax(0, $friction) };
            do { my $jo = $config->{fixture}; $jo->{restitution} = java::lang::Object::jfmax(0, $restitution) };
            $config->{circle} = ("Circle" eq ($shape // "\x{110000}"));
            $config->{width} = $width;
            $config->{height} = $height;
            $config->{offsetX} = $offsetX;
            $config->{offsetY} = $offsetY;
            $config->{draggable} = $draggable;
            $config->{button} = $button;
            $config->{force} = $force;
            $config->{frequency} = $frequency;
            $config->{damping} = $damping;
            $self->{templates}->put($name, $config);
        }
        for (my $i = 0; $i < $layers->size(); $i++) {
            my $layer = $layers->get($i);
            if ($layer->isDestroyed()) {
                next;
            }
            my $entry = $self->attach($layer, $name);
            my $anyType = $layer->{gdObject};
            $entry->{seen} = $self->{frame};
            if ((0 + $entry->{x}) != $anyType->X() || (0 + $entry->{y}) != $anyType->Y() || (0 + $entry->{angle}) != $anyType->Angle()) {
                $entry->{body}->setTransform($self->center($anyType), (($anyType->Angle()) * 3.14159265358979 / 180));
                $entry->{body}->setAwake(1);
            }
        }
}


sub configureActivation {
    my ($self, $anyType, $behavior) = @_;
        $self->{templates}->get($anyType)->{activationName} = $behavior;
}


sub anchor {
    my ($self, $anyType, $point, $x, $y) = @_;
        if ($self->{frame} == 1) {
            $self->{templates}->get($anyType)->{anchors}->put($point, ($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new($x, $y));
        }
}


sub hasAnchor {
    my ($self, $layer, $name) = @_;
        return $self->{bodies}->containsKey($layer) && ($self->{bodies}->get($layer)->{config}->{anchors}->containsKey($name) || (lc("Centre") eq lc($name)) || (lc("Center") eq lc($name)));
}


sub anchorValue {
    my ($self, $layer, $name, $horizontal) = @_;
        my $entry = $self->{bodies}->get($layer);
        my $anyType = $layer->{gdObject};
        if (!($entry->{config}->{anchors}->containsKey($name))) {
            return ($horizontal ? $anyType->CenterX() : $anyType->CenterY());
        }
        my $point = $entry->{config}->{anchors}->get($name);
        my $local = $self->point($point->{x} * abs($anyType->{scaleX}) - $anyType->{width} * 0.5, $point->{y} * abs($anyType->{scaleY}) - $anyType->{height} * 0.5);
        my $worldPoint = $entry->{body}->getWorldPoint($local);
        return $self->{scale} * (($horizontal ? $worldPoint->{x} : $worldPoint->{y}));
}


sub point {
    my ($self, $x, $y) = @_;
        return ($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new((do { my $jl = $x; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }), (do { my $jl = $y; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
}


sub center {
    my ($self, $anyType) = @_;
        return $self->point($anyType->X() + $anyType->{width} * 0.5, $anyType->Y() + $anyType->{height} * 0.5);
}


sub attach {
    my ($self, $layer, $name) = @_;
        if ($self->{bodies}->containsKey($layer)) {
            return $self->{bodies}->get($layer);
        }
        my $config = $self->{templates}->get($name);
        if (!defined($config)) {
            die java::lang::Throwable::jnew('java::lang::IllegalStateException', "Missing Physics2 definition " . ($name // 'null'));
        }
        my $anyType = $layer->{gdObject};
        $config->{body}->{position}->set($self->center($anyType));
        do { my $jo = $config->{body}; $jo->{angle} = (($anyType->Angle()) * 3.14159265358979 / 180) };
        my $body = $self->{world}->createBody($config->{body});
        if ($config->{circle}) {
            my $circle = ($java::lang::Object::jloaded{'org::jbox2d::collision::shapes::CircleShape'} // java::lang::Object::jload('org::jbox2d::collision::shapes::CircleShape'))->new();
            $circle->{m_p}->set($self->point($config->{offsetX}, $config->{offsetY}));
            my $radius = ($config->{width} > 0.0 ? $config->{width} : ((((($anyType->{width} + $anyType->{height}) & 4294967295) ^ 2147483648) - 2147483648)) * 0.25);
            $circle->{m_radius} = (do { my $jl = java::lang::Object::jfmax(0.1, $radius); my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            $config->{fixture}->{shape} = $circle;
        } else {
            my $rectangle = ($java::lang::Object::jloaded{'org::jbox2d::collision::shapes::PolygonShape'} // java::lang::Object::jload('org::jbox2d::collision::shapes::PolygonShape'))->new();
            my $w = ($config->{width} > 0.0 ? $config->{width} : $anyType->{width});
            my $h = ($config->{height} > 0.0 ? $config->{height} : $anyType->{height});
            $rectangle->setAsBox((do { my $jl = java::lang::Object::jfmax(0.1, $w) * 0.5; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }), (do { my $jl = java::lang::Object::jfmax(0.1, $h) * 0.5; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }), $self->point($config->{offsetX}, $config->{offsetY}), 0);
            $config->{fixture}->{shape} = $rectangle;
        }
        $body->createFixture($config->{fixture});
        my $entry = 'org::allbinary::game::canvas::Entry'->new($body, $config, $anyType);
        $entry->{seen} = $self->{frame};
        $self->{bodies}->put($layer, $entry);
        return $entry;
}


# throws Exception
sub connect {
    my ($self, $type, $first, $second, $data) = @_;
        if (java::lang::Object::jsame($first, $second)
            ) {
            return 0;
        }
        my $a = $self->body($first);
        my $b = $self->body($second);
        if (($type eq "Physics2::AddMotorJoint")) {
            my $link = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::FrictionJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::FrictionJointDef'))->new();
            $link->{bodyA} = $a;
            $link->{bodyB} = $b;
            $link->{collideConnected} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsJoints'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsJoints'))->enabled($data->p(9));
            my $drive = 'org::allbinary::game::canvas::Drive'->new($data, $self->{scale});
            my $handle = $self->{world}->createJoint($link);
            $self->{drives}->put($handle, $drive);
            return $self->add($handle);
        }
        return $self->add($self->{world}->createJoint(($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsJoints'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsJoints'))->create($type, $a, $b, $data, $self->{scale})));
}


# throws Exception
sub gear {
    my ($self, $data) = @_;
        my $first = $self->{joints}->get(java::lang::Object::jd2i($data->n(2)));
        my $second = $self->{joints}->get(java::lang::Object::jd2i($data->n(3)));
        if (java::lang::Object::jsame($first, $second)
             || !(((Scalar::Util::blessed($first) && $first->isa('org::jbox2d::dynamics::joints::RevoluteJoint')) || (Scalar::Util::blessed($first) && $first->isa('org::jbox2d::dynamics::joints::PrismaticJoint')))) || !(((Scalar::Util::blessed($second) && $second->isa('org::jbox2d::dynamics::joints::RevoluteJoint')) || (Scalar::Util::blessed($second) && $second->isa('org::jbox2d::dynamics::joints::PrismaticJoint'))))) {
            return 0;
        }
        my $gear = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::GearJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::GearJointDef'))->new();
        $gear->{joint1} = $first;
        $gear->{joint2} = $second;
        $gear->{bodyA} = $first->getBodyB();
        $gear->{bodyB} = $second->getBodyB();
        $gear->{ratio} = ((length($data->p(4)) == 0) ? 1 : $data->n(4));
        $gear->{collideConnected} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsJoints'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsJoints'))->enabled($data->p(5));
        return $self->add($self->{world}->createJoint($gear));
}


sub sleeping {
    my ($self, $layer) = @_;
        return $self->{bodies}->containsKey($layer) && !($self->body($layer)->isAwake());
}


sub firstJointBody {
    my ($self, $layer, $id) = @_;
        return $self->{joints}->containsKey($id) && $self->{bodies}->containsKey($layer) && java::lang::Object::jsame($self->{joints}->get($id)->getBodyA(), $self->body($layer))
            ;
}


# throws Exception
sub changeGravityY {
    my ($self, $data) = @_;
        $self->gravity((0 + $self->{world}->getGravity()->{x}), $data->speedValue($self->{world}->getGravity()->{y}, 2));
}


sub jointValue {
    my ($self, $property, $id) = @_;
        my $joint = $self->{joints}->get($id);
        if ($self->{drives}->containsKey($joint)) {
            my $drive = $self->{drives}->get($joint);
            for my $switch_value ($property) {
                my $switch_start = 6;
                    $switch_start = 0 if $switch_value eq "MotorJointOffsetX";
                    $switch_start = 1 if $switch_value eq "MotorJointOffsetY";
                    $switch_start = 2 if $switch_value eq "MotorJointAngularOffset";
                    $switch_start = 3 if $switch_value eq "MotorJointMaxForce";
                    $switch_start = 4 if $switch_value eq "MotorJointMaxTorque";
                    $switch_start = 5 if $switch_value eq "MotorJointCorrectionFactor";
                if ($switch_start <= 0) {
                    return $drive->{offset}->{x} * $self->{scale};
                }
                if ($switch_start <= 1) {
                    return $drive->{offset}->{y} * $self->{scale};
                }
                if ($switch_start <= 2) {
                    return (($drive->{angle}) * 180 / 3.14159265358979);
                }
                if ($switch_start <= 3) {
                    return $drive->{force};
                }
                if ($switch_start <= 4) {
                    return $drive->{torque};
                }
                if ($switch_start <= 5) {
                    return $drive->{correction};
                }
                if ($switch_start <= 6) {
                    return 0.0;
                }
            }
        }
        return ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsJointSettings'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsJointSettings'))->read($self->{joints}, $joint, $property, $self->{scale}, $self->{inverseStep});
}


# throws Exception
sub adjustJoint {
    my ($self, $type, $data) = @_;
        my $id = java::lang::Object::jd2i($data->n(2));
        if (!($self->{joints}->containsKey($id))) {
            return;
        }
        my $joint = $self->{joints}->get($id);
        my $property = ((length("Physics2::")) >= 0 && (length("Physics2::")) <= length($type) ? substr($type, (length("Physics2::"))) : java::lang::Object::jsubstring($type, (length("Physics2::"))));
        $joint->getBodyA()->setAwake(1);
        $joint->getBodyB()->setAwake(1);
        if ((index($property, "Enable") == 0)) {
            my $enabled = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsJoints'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsJoints'))->enabled($data->p(3));
            if ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::RevoluteJoint'))) {
                if (($property eq "EnableRevoluteJointLimits")) {
                    ($joint)->enableLimit($enabled);
                } elsif (($property eq "EnableRevoluteJointMotor")) {
                    ($joint)->enableMotor($enabled);
                }
            } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::PrismaticJoint'))) {
                if (($property eq "EnablePrismaticJointLimits")) {
                    ($joint)->enableLimit($enabled);
                } elsif (($property eq "EnablePrismaticJointMotor")) {
                    ($joint)->enableMotor($enabled);
                }
            } elsif ((Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::WheelJoint')) && ($property eq "EnableWheelJointMotor")) {
                ($joint)->enableMotor($enabled);
            }
        } elsif (($property eq "RevoluteJointLimits") && (Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::RevoluteJoint'))) {
            my $lower = (($data->n(3)) * 3.14159265358979 / 180);
            my $upper = (($data->n(4)) * 3.14159265358979 / 180);
            if ($lower <= $upper) {
                ($joint)->setLimits($lower, $upper);
            }
        } elsif (($property eq "PrismaticJointLimits") && (Scalar::Util::blessed($joint) && $joint->isa('org::jbox2d::dynamics::joints::PrismaticJoint'))) {
            my $lower = do { my $jl = $data->n(3); my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $upper = do { my $jl = $data->n(4); my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            if ($lower <= $upper) {
                ($joint)->setLimits($lower, $upper);
            }
        } elsif ($self->{drives}->containsKey($joint)) {
            my $drive = $self->{drives}->get($joint);
            if (($property eq "MotorJointOffset")) {
                $drive->{offset}->set(do { my $jl = $data->n(3); my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $data->n(4); my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            } else {
                my $value = $data->speedValue($self->jointValue($property, $id), 3);
                if (($property eq "MotorJointMaxForce") && $value >= 0.0) {
                    $drive->{force} = $value;
                } elsif (($property eq "MotorJointMaxTorque") && $value >= 0.0) {
                    $drive->{torque} = $value;
                } elsif (($property eq "MotorJointCorrectionFactor") && $value >= 0.0 && $value <= 1.0) {
                    $drive->{correction} = $value;
                } elsif (($property eq "MotorJointAngularOffset")) {
                    $drive->{angle} = (($value) * 3.14159265358979 / 180);
                }
            }
        } else {
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsJointSettings'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsJointSettings'))->update($joint, $property, $data->speedValue($self->jointValue($property, $id), 3), $self->{scale});
        }
}


sub add {
    my ($self, $joint) = @_;
        my $id = (++$self->{sequence} > 2147483647 ? ($self->{sequence} = -2147483648) : $self->{sequence});
        $self->{joints}->put($id, $joint);
        $joint->getBodyB()->setAwake(1);
        return $id;
}


sub mouse {
    my ($self, $layer, $x, $y, $force, $frequency, $damping) = @_;
        my $joint = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::MouseJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::MouseJointDef'))->new();
        $joint->{bodyA} = $self->{fixed};
        $joint->{bodyB} = $self->attach($layer, $layer->{gdObject}->{name})->{body};
        $joint->{target}->set($self->point($x, $y));
        $joint->{maxForce} = java::lang::Object::jfmax(0, $force);
        $joint->{frequencyHz} = ($frequency > 0.0 ? $frequency : 1);
        $joint->{dampingRatio} = java::lang::Object::jfmax(0, $damping);
        return $self->add($self->{world}->createJoint($joint));
}


sub target {
    my ($self, $id, $x, $y) = @_;
        if ((Scalar::Util::blessed($self->{joints}->get($id)) && $self->{joints}->get($id)->isa('org::jbox2d::dynamics::joints::MouseJoint'))) {
            ($self->{joints}->get($id))->setTarget($self->point($x, $y));
        }
}


sub remove {
    my ($self, $id) = @_;
        if ($self->{joints}->containsKey($id)) {
            my $joint = $self->{joints}->remove($id);
            $self->{drives}->remove($joint);
            $self->{world}->destroyJoint($joint);
        }
}


sub pivot {
    my ($self, $layer, $x, $y, $limit, $reference, $lower, $upper, $motor, $speed, $torque) = @_;
        my $joint = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::joints::RevoluteJointDef'} // java::lang::Object::jload('org::jbox2d::dynamics::joints::RevoluteJointDef'))->new();
        $joint->initialize(do { my $jc = $self->{fixed}; $jc }, do { my $jc = $self->attach($layer, $layer->{gdObject}->{name})->{body}; $jc }, $self->point($x, $y));
        $joint->{referenceAngle} = (($reference) * 3.14159265358979 / 180);
        $joint->{enableLimit} = $limit;
        $joint->{lowerAngle} = (($lower) * 3.14159265358979 / 180);
        $joint->{upperAngle} = (($upper) * 3.14159265358979 / 180);
        $joint->{enableMotor} = $motor;
        $joint->{motorSpeed} = (($speed) * 3.14159265358979 / 180);
        $joint->{maxMotorTorque} = $torque;
        return $self->add($self->{world}->createJoint($joint));
}


sub reactionForce {
    my ($self, $id) = @_;
        if (!($self->{joints}->containsKey($id))) {
            return 0.0;
        }
        my $force = ($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new();
        $self->{joints}->get($id)->getReactionForce(60, $force);
        return java::lang::Object::jstring_call($force, 'length');
}


sub body {
    my ($self, $layer) = @_;
        return $self->attach($layer, $layer->{gdObject}->{name})->{body};
}


sub stationary {
    my ($self, $layer) = @_;
        return java::lang::Object::jsame($self->body($layer)->getType(), ($org::jbox2d::dynamics::BodyType::STATIC // java::lang::Object::jstatic('org::jbox2d::dynamics::BodyType', 'STATIC')))
            ;
}


sub stationaryMode {
    my ($self, $layer) = @_;
        $self->body($layer)->setType(($org::jbox2d::dynamics::BodyType::STATIC // java::lang::Object::jstatic('org::jbox2d::dynamics::BodyType', 'STATIC')));
}


sub fixedRotation {
    my ($self, $layer, $fixed) = @_;
        my $body = $self->body($layer);
        if ($body->isFixedRotation() != $fixed) {
            if ($fixed) {
                $body->setAngularVelocity(0);
            }
            $body->setFixedRotation($fixed);
            $body->setAwake(1);
        }
}


sub resizeCircle {
    my ($self, $layer, $diameter) = @_;
        my $entry = $self->{bodies}->get($layer);
        if (!defined($entry) || !($entry->{config}->{circle})) {
            return;
        }
        my $circle = ($java::lang::Object::jloaded{'org::jbox2d::collision::shapes::CircleShape'} // java::lang::Object::jload('org::jbox2d::collision::shapes::CircleShape'))->new();
        $circle->{m_p}->set($self->point($entry->{config}->{offsetX}, $entry->{config}->{offsetY}));
        $circle->{m_radius} = (do { my $jl = java::lang::Object::jfmax(0.1, $diameter * 0.5); my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        $entry->{config}->{fixture}->{shape} = $circle;
        $entry->{body}->destroyFixture($entry->{body}->getFixtureList());
        $entry->{body}->createFixture($entry->{config}->{fixture});
        $entry->{body}->setTransform($self->center($layer->{gdObject}), $entry->{body}->getAngle());
}


sub velocity_j2 {
    my ($self, $layer, $velocityX) = @_;
        my $v = $self->body($layer)->getLinearVelocity();
        return (($velocityX ? $v->{x} : $v->{y})) * $self->{scale};
}


sub velocity_j3 {
    my ($self, $layer, $x, $y) = @_;
        my $body = $self->body($layer);
        $body->setLinearVelocity($self->point($x, $y));
        $body->setAwake(1);
}

sub velocity {
    my ($invocant, @arguments) = @_;
    return velocity_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return velocity_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method velocity takes " . scalar(@arguments) . " arguments";
}


sub damping_j1 {
    my ($self, $layer) = @_;
        return $self->body($layer)->getLinearDamping();
}


sub damping_j2 {
    my ($self, $layer, $value) = @_;
        $self->body($layer)->setLinearDamping(java::lang::Object::jfmax(0, $value));
}

sub damping {
    my ($invocant, @arguments) = @_;
    return damping_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return damping_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method damping takes " . scalar(@arguments) . " arguments";
}


sub torque {
    my ($self, $layer, $value) = @_;
        $self->body($layer)->applyTorque($value);
}


sub dragging {
    my ($self, $layer) = @_;
        return $self->{bodies}->containsKey($layer) && $self->{bodies}->get($layer)->{dragId} > 0;
}


sub release {
    my ($self, $layer) = @_;
        if ($self->dragging($layer)) {
            my $entry = $self->{bodies}->get($layer);
            $self->remove($entry->{dragId});
            $entry->{dragId} = 0;
        }
}


sub dragButton {
    my ($self, $layer, $name) = @_;
        if ($self->{bodies}->containsKey($layer)) {
            $self->{bodies}->get($layer)->{config}->{button} = $name;
        }
}


sub dragSetting {
    my ($self, $layer, $property, $value) = @_;
        if (!($self->{bodies}->containsKey($layer))) {
            return;
        }
        my $config = $self->{bodies}->get($layer)->{config};
        if (("SetMaxForce" eq ($property // "\x{110000}"))) {
            $config->{force} = $value;
        }
        if (("SetFrequency" eq ($property // "\x{110000}"))) {
            $config->{frequency} = $value;
        }
        if (("SetDamping" eq ($property // "\x{110000}"))) {
            $config->{damping} = $value;
        }
}


sub mass {
    my ($self, $layer) = @_;
        if (!($self->{bodies}->containsKey($layer)) && !($self->{templates}->containsKey($layer->{gdObject}->{name}))) {
            return 0.0;
        }
        my $body = $self->body($layer);
        $body->setAwake(1);
        return $body->getMass();
}


sub massCenter {
    my ($self, $layer, $horizontal) = @_;
        if (!($self->{bodies}->containsKey($layer)) && !($self->{templates}->containsKey($layer->{gdObject}->{name}))) {
            return ($horizontal ? $layer->{gdObject}->CenterX() : $layer->{gdObject}->CenterY());
        }
        my $center = $self->body($layer)->getWorldCenter();
        return (($horizontal ? $center->{x} : $center->{y})) * $self->{scale};
}


sub impulseToward {
    my ($self, $layer, $magnitude, $x, $y, $px, $py) = @_;
        my $position = $self->body($layer)->getPosition();
        my $angle = atan2(do { my $jl = $y; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } - $position->{y}, do { my $jl = $x; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } - $position->{x});
        $self->impulseAt($layer, $magnitude * cos($angle), $magnitude * sin($angle), $px, $py);
}


sub impulseAt {
    my ($self, $layer, $x, $y, $px, $py) = @_;
        $self->body($layer)->applyLinearImpulse(($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new($x, $y), $self->point($px, $py));
}


sub forceAt {
    my ($self, $layer, $x, $y, $px, $py) = @_;
        $self->body($layer)->applyForce(($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new($x, $y), $self->point($px, $py));
}


sub dynamic {
    my ($self, $layer) = @_;
        $self->attach($layer, $layer->{gdObject}->{name})->{body}->setType(($org::jbox2d::dynamics::BodyType::DYNAMIC // java::lang::Object::jstatic('org::jbox2d::dynamics::BodyType', 'DYNAMIC')));
}


sub force {
    my ($self, $layer, $strength, $x, $y, $px, $py) = @_;
        my $body = $self->attach($layer, $layer->{gdObject}->{name})->{body};
        my $direction = $self->point($x, $y)->sub($body->getPosition());
        if ($direction->normalize() > 0.0) {
            $body->applyForce($direction->mulLocal($strength), $self->point($px, $py));
        }
}


sub touching_j3_1 {
    my ($self, $layer, $others, $started) = @_;
        for my $other (@{java::lang::Object::jforeach($others)}) {
            if ($self->touching_jsig_GDGameLayer_GDGameLayer_BOOLEAN($layer, $other, $started)) {
                return 1;
            }
        }
        return 0;
}
BEGIN { *touching_jsig_GDGameLayer_ArrayList_BOOLEAN = \&touching_j3_1; }


sub touching_j3_2 {
    my ($self, $layer, $other, $started) = @_;
        if (!($self->{bodies}->containsKey($layer))) {
            return 0;
        }
        my $entry = $self->{bodies}->get($layer);
        if (!($entry->{trackingContacts})) {
            $entry->{trackingContacts} = 1;
            $entry->{contacts}->sample($entry->{body});
        }
        return $self->{bodies}->containsKey($other) && $entry->{contacts}->touching($self->{bodies}->get($other)->{body}, $started);
}
BEGIN { *touching_jsig_GDGameLayer_GDGameLayer_BOOLEAN = \&touching_j3_2; }

sub touching {
    my ($invocant, @arguments) = @_;
    return touching_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method touching takes " . scalar(@arguments) . " arguments";
}

sub touching_j3 {
    my ($invocant, @arguments) = @_;
    return touching_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::game::layer::GDGameLayer')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && !ref($arguments[2]);
    return touching_j3_2($invocant, @arguments);
}


# throws Exception
sub step {
    my ($self, $state, $elapsed) = @_;
        $self->{contactQueries}->clear();
        my $it = $self->{bodies}->keySet()->iterator();
        while ($it->hasNext()) {
            my $layer = $it->next();
            my $entry = $self->{bodies}->get($layer);
            if ($entry->{seen} == $self->{frame} && !($layer->isDestroyed())) {
                my $anyType = $layer->{gdObject};
                my $moved = ((0 + $entry->{x}) != $anyType->X() || (0 + $entry->{y}) != $anyType->Y()) && $state->{eventForces}->speed($layer) > 0.0;
                if ($moved || (0 + $entry->{angle}) != $anyType->Angle()) {
                    my $position = ($moved ? $self->center($anyType) : $entry->{body}->getPosition());
                    $entry->{body}->setTransform($position, (($anyType->Angle()) * 3.14159265358979 / 180));
                    $entry->{body}->setAwake(1);
                }
            }
            if ($entry->{seen} != $self->{frame} || $layer->isDestroyed()) {
                my $joints = $self->{joints}->values()->iterator();
                while ($joints->hasNext()) {
                    my $joint = $joints->next();
                    if (java::lang::Object::jsame($joint->getBodyB(), $entry->{body})
             || java::lang::Object::jsame($joint->getBodyA(), $entry->{body})
            ) {
                        $self->{drives}->remove($joint);
                        $joints->remove();
                    }
                }
                $self->{world}->destroyBody($entry->{body});
                $it->remove();
                next;
            }
            my $config = $entry->{config};
            if (!((length($config->{activationName}) == 0))) {
                my $active = $state->enabled($layer, $config->{activationName});
                if ($entry->{body}->isActive() != $active) {
                    if ($active) {
                        $entry->{body}->setTransform($self->center($layer->{gdObject}), (($layer->{gdObject}->Angle()) * 3.14159265358979 / 180));
                        $entry->{body}->setAwake(1);
                    }
                    $entry->{body}->setActive($active);
                }
                if (!($active)) {
                    if ($entry->{dragId} > 0) {
                        $self->remove($entry->{dragId});
                        $entry->{dragId} = 0;
                    }
                    $entry->{contacts}->begin($entry->{body});
                    next;
                }
            }
            if ($entry->{trackingContacts}) {
                $self->{contactQueries}->add($entry);
            }
            if (!($config->{draggable})) {
                next;
            }
            if ($entry->{dragId} == 0 && $state->{touchStarted} && $state->pointerDown($config->{button})) {
                $entry->{dragPointer} = $state->physicsPress($layer);
                if ($entry->{dragPointer} != ($org::allbinary::game::canvas::GDInstructionState::NO_PHYSICS_POINTER // java::lang::Object::jstatic('org::allbinary::game::canvas::GDInstructionState', 'NO_PHYSICS_POINTER'))) {
                    $entry->{dragId} = $self->mouse($layer, $state->physicsPointer($layer, $entry->{dragPointer}, 1, 1), $state->physicsPointer($layer, $entry->{dragPointer}, 1, 0), $config->{force}, $config->{frequency}, $config->{damping});
                }
            }
            if ($entry->{dragId} > 0) {
                if ($state->pointerDown($config->{button}) && $state->physicsHeld($entry->{dragPointer})) {
                    $self->target((0 + $entry->{dragId}), $state->physicsPointer($layer, $entry->{dragPointer}, 0, 1), $state->physicsPointer($layer, $entry->{dragPointer}, 0, 0));
                } else {
                    $self->remove($entry->{dragId});
                    $entry->{dragId} = 0;
                }
            }
        }
        if ($elapsed <= 0) {
            return;
        }
        if ($self->{rate} == 0.0) {
            $self->{world}->clearForces();
            return;
        }
        my $seconds = (List::Util::min(100, $elapsed) * $self->{rate} / 1000.0);
        for my $entry (@{java::lang::Object::jforeach($self->{contactQueries})}) {
            $entry->{contacts}->begin($entry->{body});
        }
        my $steps = List::Util::min(60, List::Util::max(1, java::lang::Object::jd2i(POSIX::ceil($seconds * 60.0))));
        for (my $frameIndex = 0; $frameIndex < $steps; $frameIndex++) {
            if (!($self->{drives}->isEmpty())) {
                for my $joint (@{java::lang::Object::jforeach($self->{drives}->keySet())}) {
                    $self->{drives}->get($joint)->step($joint, do { my $jl = $seconds; my $jr = $steps; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                }
            }
            if ($seconds > 0.0) {
                $self->{inverseStep} = do { my $jl = $steps; my $jr = $seconds; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            }
            $self->{pool}->step($self->{world}, do { my $jl = $seconds; my $jr = $steps; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, 8, 4);
            for my $entry (@{java::lang::Object::jforeach($self->{contactQueries})}) {
                $entry->{contacts}->sample($entry->{body});
            }
        }
        $self->{world}->clearForces();
        for my $layer (@{java::lang::Object::jforeach($self->{bodies}->keySet())}) {
            my $entry = $self->{bodies}->get($layer);
            if (!($entry->{body}->isActive()) || java::lang::Object::jsame($entry->{body}->getType(), ($org::jbox2d::dynamics::BodyType::STATIC // java::lang::Object::jstatic('org::jbox2d::dynamics::BodyType', 'STATIC')))
            ) {
                next;
            }
            my $anyType = $layer->{gdObject};
            my $position = $entry->{body}->getPosition();
            $entry->{x} = java::lang::Object::jround_int($position->{x} * $self->{scale} - $anyType->{width} * 0.5);
            $entry->{y} = java::lang::Object::jround_int($position->{y} * $self->{scale} - $anyType->{height} * 0.5);
            $entry->{angle} = ((int(java::lang::Object::jround_long(java::lang::Object::jdrem((($entry->{body}->getAngle()) * 180 / 3.14159265358979), 360.0))) + 32768) % 65536 - 32768);
            $layer->setPosition($entry->{x}, $entry->{y}, $layer->getZP());
            if ((0 + $entry->{angle}) != $anyType->Angle()) {
                $anyType->setAngle($entry->{angle}, $layer);
            }
            $layer->updateGDObject($elapsed);
            $entry->{angle} = $anyType->Angle();
        }
        for my $camera (@{java::lang::Object::jforeach($self->{cameraTargets}->keySet())}) {
            my $target = $self->{cameraTargets}->get($camera);
            if ($self->{bodies}->containsKey($target) && !($target->isDestroyed())) {
                my $focus = $target->{gdObject};
                my $util = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))->getInstance();
                $state->centerWorldView($camera, (((($focus->X() + int($focus->{width} / 2) - int($util->SceneWindowWidth() / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($focus->Y() + int($focus->{height} / 2) - int($util->SceneWindowHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
        $self->{cameraTargets}->clear();
}
{
    package org::allbinary::game::canvas::Config;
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
        $self->{activationName} = "";
        $self->{body} = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::BodyDef'} // java::lang::Object::jload('org::jbox2d::dynamics::BodyDef'))->new();
        $self->{fixture} = ($java::lang::Object::jloaded{'org::jbox2d::dynamics::FixtureDef'} // java::lang::Object::jload('org::jbox2d::dynamics::FixtureDef'))->new();
        $self->{anchors} = 'java::util::HashMap'->new();
        $self->{circle} = 0 unless exists $self->{circle};
        $self->{width} = 0.0 unless exists $self->{width};
        $self->{height} = 0.0 unless exists $self->{height};
        $self->{offsetX} = 0.0 unless exists $self->{offsetX};
        $self->{offsetY} = 0.0 unless exists $self->{offsetY};
        $self->{draggable} = 0 unless exists $self->{draggable};
        $self->{button} = "Left";
        $self->{force} = 0.0 unless exists $self->{force};
        $self->{frequency} = 0.0 unless exists $self->{frequency};
        $self->{damping} = 0.0 unless exists $self->{damping};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    }

{
    package org::allbinary::game::canvas::Entry;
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
        $self->{body} = undef unless exists $self->{body};
        $self->{config} = undef unless exists $self->{config};
        $self->{x} = 0 unless exists $self->{x};
        $self->{y} = 0 unless exists $self->{y};
        $self->{angle} = 0 unless exists $self->{angle};
        $self->{seen} = 0 unless exists $self->{seen};
        $self->{dragId} = 0 unless exists $self->{dragId};
        $self->{dragPointer} = ($org::allbinary::game::canvas::GDInstructionState::NO_PHYSICS_POINTER // java::lang::Object::jstatic('org::allbinary::game::canvas::GDInstructionState', 'NO_PHYSICS_POINTER'));
        $self->{trackingContacts} = 0 unless exists $self->{trackingContacts};
        $self->{contacts} = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDPhysicsContacts'} // java::lang::Object::jload('org::allbinary::game::canvas::GDPhysicsContacts'))->new();
    }
    

    sub new {
        my ($class, $body, $config, $anyType) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{body} = $body;
            $self->{config} = $config;
            $self->{x} = $anyType->X();
            $self->{y} = $anyType->Y();
            $self->{angle} = $anyType->Angle();
        return $self;
    }
    }

{
    # collision filtering, while a bounded impulse follows the requested relative pose.
    package org::allbinary::game::canvas::Drive;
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
        $self->{offset} = undef unless exists $self->{offset};
        $self->{angle} = 0.0 unless exists $self->{angle};
        $self->{force} = 0.0 unless exists $self->{force};
        $self->{torque} = 0.0 unless exists $self->{torque};
        $self->{correction} = 0.0 unless exists $self->{correction};
    }
    

    sub new {
        my ($class, $data, $scale) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{offset} = ($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new(do { my $jl = $data->n(3); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $data->n(4); my $jr = $scale; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            $self->{angle} = (($data->n(5)) * 3.14159265358979 / 180);
            $self->{force} = java::lang::Object::jfmax(0, $data->n(6));
            $self->{torque} = java::lang::Object::jfmax(0, $data->n(7));
            $self->{correction} = ((length($data->p(8)) == 0) ? 0.3 : java::lang::Object::jfmax(0, java::lang::Object::jfmin(1, $data->n(8))));
        return $self;
    }
    

    sub step {
        my ($self, $joint, $dt) = @_;
            my $a = $joint->getBodyA();
            my $b = $joint->getBodyB();
            my $target = $a->getWorldPoint($self->{offset});
            my $error = $target->sub($b->getPosition());
            my $desired = $error->mulLocal(do { my $jl = $self->{correction}; my $jr = $dt; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })->addLocal($a->getLinearVelocityFromWorldPoint($target))->subLocal($b->getLinearVelocity());
            my $speed = $desired->normalize();
            my $arm = ($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->cross($target->sub($a->getWorldCenter()), $desired);
            my $inverse = $a->{m_invMass} + $b->{m_invMass} + $arm * $arm * $a->{m_invI};
            if ($inverse > 0.0 && $speed > 0.0) {
                my $impulse = $desired->mulLocal(List::Util::min($self->{force} * $dt, do { my $jl = $speed; my $jr = $inverse; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $b->applyLinearImpulse($impulse, $b->getWorldCenter());
                $a->applyLinearImpulse($impulse->negate(), $target);
            }
            my $angularInverse = $a->{m_invI} + $b->{m_invI};
            if ($angularInverse > 0.0) {
                my $delta = $a->getAngle() + $self->{angle} - $b->getAngle();
                my $required = do { my $jl = (do { my $jl = $delta * $self->{correction}; my $jr = $dt; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } + $a->getAngularVelocity() - $b->getAngularVelocity()); my $jr = $angularInverse; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                my $impulse = java::lang::Object::jfmax(-$self->{torque} * $dt, java::lang::Object::jfmin($self->{torque} * $dt, $required));
                $b->applyAngularImpulse($impulse);
                $a->applyAngularImpulse(-$impulse);
            }
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
use java::util::HashMap ();
use java::util::IdentityHashMap ();
use java::util::Iterator ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::jbox2d::collision::shapes::CircleShape ();
# lazy: use org::jbox2d::collision::shapes::PolygonShape ();
# lazy: use org::jbox2d::common::Vec2 ();
# lazy: use org::jbox2d::dynamics::Body ();
# lazy: use org::jbox2d::dynamics::BodyDef ();
use org::jbox2d::dynamics::BodyType ();
# lazy: use org::jbox2d::dynamics::FixtureDef ();
# lazy: use org::jbox2d::dynamics::World ();
# lazy: use org::jbox2d::dynamics::joints::FrictionJointDef ();
# lazy: use org::jbox2d::dynamics::joints::GearJointDef ();
# lazy: use org::jbox2d::dynamics::joints::Joint ();
# lazy: use org::jbox2d::dynamics::joints::PrismaticJoint ();
# lazy: use org::jbox2d::dynamics::joints::RevoluteJoint ();
# lazy: use org::jbox2d::dynamics::joints::WheelJoint ();
# lazy: use org::jbox2d::dynamics::joints::MouseJoint ();
# lazy: use org::jbox2d::dynamics::joints::MouseJointDef ();
# lazy: use org::jbox2d::dynamics::joints::RevoluteJointDef ();
# lazy: use org::allbinary::game::canvas::GDPhysicsPool ();
use org::allbinary::game::canvas::GDInstructionState ();
# lazy: use org::allbinary::game::canvas::GDPhysicsContacts ();
# lazy: use org::allbinary::game::canvas::GDPhysicsJoints ();
# lazy: use org::allbinary::game::canvas::GDPhysicsJointSettings ();

1;

