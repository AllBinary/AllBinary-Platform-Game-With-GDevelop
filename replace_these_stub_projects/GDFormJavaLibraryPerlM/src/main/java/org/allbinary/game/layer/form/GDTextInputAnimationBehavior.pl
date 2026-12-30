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

package org::allbinary::game::layer::form::GDTextInputAnimationBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::form::GDItemAnimationBehavior','org::allbinary::game::layer::form::GDGameLayerItemStateListener';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub init {
    my ($self, $gdObject, $animationInterfaceFactoryInterfaceArray) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::init');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub setAnimationArray {
    my ($self, $animationArray) = @_;
    return $self->SUPER::setAnimationArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAnimationArray');
}


sub add {
    my ($self, $gameLayer) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::add');
}


sub itemStateChanged {
    my ($self, $gameLayerAsItem) = @_;
    return $self->SUPER::itemStateChanged(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::itemStateChanged');
}


sub onMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
    return $self->SUPER::onMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) && __PACKAGE__->can('SUPER::onMotionGestureEvent');
}


sub keyPressed {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyPressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyPressed');
}


sub setFocus {
    my ($self, $hasFocus) = @_;
    return $self->SUPER::setFocus(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFocus');
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
use org::allbinary::game::layer::form::GDItemAnimationBehavior ();
use org::allbinary::game::layer::form::GDGameLayerItemStateListener ();

1;

