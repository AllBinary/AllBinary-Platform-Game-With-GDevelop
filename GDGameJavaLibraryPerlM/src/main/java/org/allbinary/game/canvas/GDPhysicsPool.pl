# Generated Code Do Not Modify

# Keep solver scratch objects scoped to one Box2D step. 
package org::allbinary::game::canvas::GDPhysicsPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::jbox2d::pooling::IWorldPool';


sub _init_fields {
    my ($self) = @_;
    $self->{pool} = ($java::lang::Object::jloaded{'org::jbox2d::pooling::normal::DefaultWorldPool'} // java::lang::Object::jload('org::jbox2d::pooling::normal::DefaultWorldPool'))->new(($org::jbox2d::dynamics::World::WORLD_POOL_SIZE // java::lang::Object::jstatic('org::jbox2d::dynamics::World', 'WORLD_POOL_SIZE')), ($org::jbox2d::dynamics::World::WORLD_POOL_CONTAINER_SIZE // java::lang::Object::jstatic('org::jbox2d::dynamics::World', 'WORLD_POOL_CONTAINER_SIZE')));
    $self->{rotationStack} = 'java::util::ArrayList'->new();
    $self->{vectorStack} = 'java::util::ArrayList'->new();
    $self->{rotations} = 0 unless exists $self->{rotations};
    $self->{vectors} = 0 unless exists $self->{vectors};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub step {
    my ($self, $world, $seconds, $velocityIterations, $positionIterations) = @_;
        my $startRotations = $self->{rotations};
        my $startVectors = $self->{vectors};
        $world->step($seconds, $velocityIterations, $positionIterations);
        if ($self->{rotations} > $startRotations) {
            $self->pushRot((((($self->{rotations} - $startRotations) & 4294967295) ^ 2147483648) - 2147483648));
        }
        if ($self->{vectors} > $startVectors) {
            $self->pushVec2((((($self->{vectors} - $startVectors) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub popRot {
    my ($self) = @_;
        if ((0 + $self->{rotations}) == $self->{rotationStack}->size()) {
            $self->{rotationStack}->add(($java::lang::Object::jloaded{'org::jbox2d::common::Rot'} // java::lang::Object::jload('org::jbox2d::common::Rot'))->new());
        }
        return $self->{rotationStack}->get(($self->{rotations}++ + 0 * ($self->{rotations} > 2147483647 && ($self->{rotations} = -2147483648))));
}


sub pushRot {
    my ($self, $count) = @_;
        if ($count < 0 || $count > $self->{rotations}) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Rotation pool underflow");
        }
        $self->{rotations} = (((($self->{rotations} - ($count)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub popVec2_j0 {
    my ($self) = @_;
        if ((0 + $self->{vectors}) == $self->{vectorStack}->size()) {
            $self->{vectorStack}->add(($java::lang::Object::jloaded{'org::jbox2d::common::Vec2'} // java::lang::Object::jload('org::jbox2d::common::Vec2'))->new());
        }
        return $self->{vectorStack}->get(($self->{vectors}++ + 0 * ($self->{vectors} > 2147483647 && ($self->{vectors} = -2147483648))));
}


sub popVec2_j1 {
    my ($self, $count) = @_;
        my $values = [(undef) x ($count)];
        for (my $index = 0; $index < $count; $index++) {
            $values->[$index] = $self->popVec2();
        }
        return $values;
}

sub popVec2 {
    my ($invocant, @arguments) = @_;
    return popVec2_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return popVec2_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method popVec2 takes " . scalar(@arguments) . " arguments";
}


sub pushVec2 {
    my ($self, $count) = @_;
        if ($count < 0 || $count > $self->{vectors}) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Vector pool underflow");
        }
        $self->{vectors} = (((($self->{vectors} - ($count)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getPolyContactStack {
    my ($self) = @_;
        return $self->{pool}->getPolyContactStack();
}


sub getCircleContactStack {
    my ($self) = @_;
        return $self->{pool}->getCircleContactStack();
}


sub getPolyCircleContactStack {
    my ($self) = @_;
        return $self->{pool}->getPolyCircleContactStack();
}


sub getEdgeCircleContactStack {
    my ($self) = @_;
        return $self->{pool}->getEdgeCircleContactStack();
}


sub getEdgePolyContactStack {
    my ($self) = @_;
        return $self->{pool}->getEdgePolyContactStack();
}


sub getChainCircleContactStack {
    my ($self) = @_;
        return $self->{pool}->getChainCircleContactStack();
}


sub getChainPolyContactStack {
    my ($self) = @_;
        return $self->{pool}->getChainPolyContactStack();
}


sub popVec3_j0 {
    my ($self) = @_;
        return $self->{pool}->popVec3();
}


sub popVec3_j1 {
    my ($self, $count) = @_;
        return $self->{pool}->popVec3($count);
}

sub popVec3 {
    my ($invocant, @arguments) = @_;
    return popVec3_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return popVec3_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method popVec3 takes " . scalar(@arguments) . " arguments";
}


sub pushVec3 {
    my ($self, $count) = @_;
        $self->{pool}->pushVec3($count);
}


sub popMat22_j0 {
    my ($self) = @_;
        return $self->{pool}->popMat22();
}


sub popMat22_j1 {
    my ($self, $count) = @_;
        return $self->{pool}->popMat22($count);
}

sub popMat22 {
    my ($invocant, @arguments) = @_;
    return popMat22_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return popMat22_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method popMat22 takes " . scalar(@arguments) . " arguments";
}


sub pushMat22 {
    my ($self, $count) = @_;
        $self->{pool}->pushMat22($count);
}


sub popMat33 {
    my ($self) = @_;
        return $self->{pool}->popMat33();
}


sub pushMat33 {
    my ($self, $count) = @_;
        $self->{pool}->pushMat33($count);
}


sub popAABB_j0 {
    my ($self) = @_;
        return $self->{pool}->popAABB();
}


sub popAABB_j1 {
    my ($self, $count) = @_;
        return $self->{pool}->popAABB($count);
}

sub popAABB {
    my ($invocant, @arguments) = @_;
    return popAABB_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return popAABB_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method popAABB takes " . scalar(@arguments) . " arguments";
}


sub pushAABB {
    my ($self, $count) = @_;
        $self->{pool}->pushAABB($count);
}


sub getCollision {
    my ($self) = @_;
        return $self->{pool}->getCollision();
}


sub getTimeOfImpact {
    my ($self) = @_;
        return $self->{pool}->getTimeOfImpact();
}


sub getDistance {
    my ($self) = @_;
        return $self->{pool}->getDistance();
}


sub getFloatArray {
    my ($self, $count) = @_;
        return $self->{pool}->getFloatArray($count);
}


sub getIntArray {
    my ($self, $count) = @_;
        return $self->{pool}->getIntArray($count);
}


sub getVec2Array {
    my ($self, $count) = @_;
        return $self->{pool}->getVec2Array($count);
}

use java::lang::Object ();
use java::util::ArrayList ();
# lazy: use org::jbox2d::collision::AABB ();
# lazy: use org::jbox2d::collision::Collision ();
# lazy: use org::jbox2d::collision::Distance ();
# lazy: use org::jbox2d::collision::TimeOfImpact ();
# lazy: use org::jbox2d::common::Mat22 ();
# lazy: use org::jbox2d::common::Mat33 ();
# lazy: use org::jbox2d::common::Rot ();
# lazy: use org::jbox2d::common::Vec2 ();
# lazy: use org::jbox2d::common::Vec3 ();
use org::jbox2d::dynamics::World ();
# lazy: use org::jbox2d::dynamics::contacts::Contact ();
# lazy: use org::jbox2d::pooling::IDynamicStack ();
use org::jbox2d::pooling::IWorldPool ();
# lazy: use org::jbox2d::pooling::normal::DefaultWorldPool ();

1;

