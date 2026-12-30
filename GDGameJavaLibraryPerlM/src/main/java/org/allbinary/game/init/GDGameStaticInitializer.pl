#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

package org::allbinary::game::init::GDGameStaticInitializer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::init::CommonGameInitialization';



sub new {
    my ($class, $resourceInitializationArray, $portion) = @_;
    my $self = $class->SUPER::new($resourceInitializationArray, $portion);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub initGame {
    my ($self) = @_;
    return $self->SUPER::initGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initGame');
}

use java::lang::Object ();
# lazy: use org::allbinary::game::resource::ResourceInitialization ();
use org::allbinary::game::init::CommonGameInitialization ();

1;

