# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

package org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener';

tie our $NULL_GD_MOTION_GESTURE_EVENT_LISTENER, 'java::lang::LazyStatic', sub { 'org::allbinary::input::motion::gesture::observer::GDMotionGestureEventListener'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{initialized} = 0;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
}


sub onMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
}


sub onScrolledMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();

1;

