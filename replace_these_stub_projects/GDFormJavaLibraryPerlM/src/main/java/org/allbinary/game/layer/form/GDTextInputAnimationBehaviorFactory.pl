# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::game::layer::form::GDTextInputAnimationBehaviorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::GDAnimationBehaviorBaseFactory';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::form::GDTextInputAnimationBehaviorFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::form::GDTextInputAnimationBehaviorFactory::instance;
}


sub create {
    my ($self) = @_;
    return $self->SUPER::create(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::create');
        return ($java::lang::Object::jloaded{'org::allbinary::game::layer::form::GDTextInputAnimationBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::form::GDTextInputAnimationBehavior'))->new();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::GDAnimationBehaviorBase ();
use org::allbinary::game::layer::GDAnimationBehaviorBaseFactory ();
# lazy: use org::allbinary::game::layer::form::GDTextInputAnimationBehavior ();

1;

