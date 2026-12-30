# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify

package org::allbinary::game::layer::behavior::GDBehaviorUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::behavior::GDBehaviorUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{PATHFINDING_BEHAVIOR_INDEX} = 0;
    $self->{DRAGGABLE_BEHAVIOR_INDEX} = 1;
    $self->{PHYSICS2_BEHAVIOR_INDEX} = 2;
    $self->{TOPDOWNMOVEMENT_BEHAVIOR_INDEX} = (((($self->{PHYSICS2_BEHAVIOR_INDEX} + 1) & 4294967295) ^ 2147483648) - 2147483648);
    $self->{SPRITEPROJECTION_BEHAVIOR_INDEX} = (((($self->{TOPDOWNMOVEMENT_BEHAVIOR_INDEX} + 1) & 4294967295) ^ 2147483648) - 2147483648);
    $self->{MAX} = (((($self->{SPRITEPROJECTION_BEHAVIOR_INDEX} + 1) & 4294967295) ^ 2147483648) - 2147483648);
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::game::layer::behavior::GDBehaviorUtil::instance;
}


sub getInstance_j1 {
    my ($self, $index) = @_;
        if ($index == $self->{PATHFINDING_BEHAVIOR_INDEX}) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::layer::behavior::PathFindingBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::behavior::PathFindingBehavior'))->getInstance();
        } elsif ($index == $self->{DRAGGABLE_BEHAVIOR_INDEX}) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::layer::behavior::DraggableBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::behavior::DraggableBehavior'))->getInstance();
        } else {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::behavior::DraggableBehavior ();
# lazy: use org::allbinary::game::layer::behavior::PathFindingBehavior ();

1;

