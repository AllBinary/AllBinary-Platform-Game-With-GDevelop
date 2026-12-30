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

package org::allbinary::game::layer::special::TempMovementBehaviorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::special::TempMovementBehaviorFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{movementBehavior} = ($org::allbinary::game::layer::special::TempMovementBehavior::NULL_TEMP_MOVEMENT_BEHAVIOR // java::lang::Object::jstatic('org::allbinary::game::layer::special::TempMovementBehavior', 'NULL_TEMP_MOVEMENT_BEHAVIOR'));
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::special::TempMovementBehaviorFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::layer::special::TempMovementBehavior ();

1;

