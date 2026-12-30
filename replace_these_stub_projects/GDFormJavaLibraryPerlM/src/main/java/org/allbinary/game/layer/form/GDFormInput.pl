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

package org::allbinary::game::layer::form::GDFormInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::input::KeyInterface','org::allbinary::game::input::event::DownGameKeyEventListenerInterface','org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener','org::allbinary::game::input::event::RawKeyEventListener','org::allbinary::game::input::event::DownKeyEventListenerInterface';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub onEventRaw {
    my ($self, $keyCode, $deviceId, $repeated) = @_;
}


sub onEvent {
    my ($self, $eventObject) = @_;
}


sub onPressGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
}


sub onDownGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
}


# throws Exception
sub onDownKeyEvent {
    my ($self, $keyInteger) = @_;
}


# throws Exception
sub onDownKey {
    my ($self, $keyInteger) = @_;
}


sub onUpGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
}


sub onMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
}


sub onScrolledMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
}


sub keyPressed {
    my ($self, $keyCode) = @_;
}


sub keyReleased {
    my ($self, $keyCode) = @_;
}


sub keyPressedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
}


sub keyReleasedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
}


sub reset {
    my ($self) = @_;
}

use java::lang::Object ();
use org::allbinary::game::input::KeyInterface ();
use org::allbinary::game::input::event::DownGameKeyEventListenerInterface ();
use org::allbinary::game::input::event::DownKeyEventListenerInterface ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventListenerInterface ();
use org::allbinary::game::input::event::RawKeyEventListener ();
# lazy: use org::allbinary::game::input::event::UpGameKeyEventListenerInterface ();
use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

