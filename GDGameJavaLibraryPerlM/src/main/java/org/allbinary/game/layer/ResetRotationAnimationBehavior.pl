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

package org::allbinary::game::layer::ResetRotationAnimationBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::ResetAnimationBehavior';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::ResetRotationAnimationBehavior'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{frameUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::FrameUtil'} // java::lang::Object::jload('org::allbinary::math::FrameUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::ResetRotationAnimationBehavior::instance;
}


sub resetAnimation {
    my ($self, $indexedAnimationInterfaceArray, $animationIndex) = @_;
    return $self->SUPER::resetAnimation(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::resetAnimation');
        $indexedAnimationInterfaceArray->[$animationIndex]->setFrame($self->{frameUtil}->getFrameForAngle(((int(0) + 32768) % 65536 - 32768), 1));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::math::FrameUtil ();
use org::allbinary::game::layer::ResetAnimationBehavior ();

1;

