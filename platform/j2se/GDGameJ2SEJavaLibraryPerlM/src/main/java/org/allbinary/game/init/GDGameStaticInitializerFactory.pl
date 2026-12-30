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

package org::allbinary::game::init::GDGameStaticInitializerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::init::BasicBuildGameInitializerFactory';

tie our $STATIC, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::game::init::J2MEGDGameStaticInitializer'} // java::lang::Object::jload('org::allbinary::game::init::J2MEGDGameStaticInitializer'))->new([($java::lang::Object::jloaded{'org::allbinary::game::resource::GDGameJ2MEEarlyResourceInitialization'} // java::lang::Object::jload('org::allbinary::game::resource::GDGameJ2MEEarlyResourceInitialization'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::init::GDGameResourceInitialization'} // java::lang::Object::jload('org::allbinary::game::init::GDGameResourceInitialization'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::init::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization'} // java::lang::Object::jload('org::allbinary::game::init::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::init::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization'} // java::lang::Object::jload('org::allbinary::game::init::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization'))->new()], 15) };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($self) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInstance');
        return $org::allbinary::game::init::GDGameStaticInitializerFactory::STATIC;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::resource::ResourceInitialization ();
# lazy: use org::allbinary::game::resource::GDGameJ2MEEarlyResourceInitialization ();
use org::allbinary::game::init::BasicBuildGameInitializerFactory ();
# lazy: use org::allbinary::game::init::J2MEGDGameStaticInitializer ();
# lazy: use org::allbinary::game::init::GDGameResourceInitialization ();
# lazy: use org::allbinary::game::init::GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization ();
# lazy: use org::allbinary::game::init::GDGameJ2MEAnimationInterfaceFactoryResourceInitialization ();

1;

