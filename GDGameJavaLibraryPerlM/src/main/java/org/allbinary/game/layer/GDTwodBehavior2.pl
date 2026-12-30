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

package org::allbinary::game::layer::GDTwodBehavior2;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::GDTwodBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{rotationRemainder_pGDTwodBehavior2} = 0.0 unless exists $self->{rotationRemainder_pGDTwodBehavior2};
}


sub new {
    my ($class, $animationBehavior) = @_;
    my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
use org::allbinary::game::layer::GDTwodBehavior ();

1;

