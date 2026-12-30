# Generated Code Do Not Modify

package org::allbinary::game::layer::form::GDForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::input::event::RawKeyEventListener','org::allbinary::game::input::event::DownKeyEventListenerInterface';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub onEventRaw {
    my ($self, $keyCode, $deviceId, $repeated) = @_;
}


sub submit {
    my ($self) = @_;
}


sub open {
    my ($self) = @_;
}


# throws Exception
sub close {
    my ($self) = @_;
}


sub onMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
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


sub onEvent {
    my ($self, $eventObject) = @_;
}


sub append {
    my ($self, $gameLayerAsItem) = @_;
        return -1;
}


sub delete {
    my ($self, $itemNum) = @_;
}


sub deleteAll {
    my ($self) = @_;
}


sub get {
    my ($self, $itemNum) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getHeight {
    my ($self) = @_;
        return -1;
}


sub getWidth {
    my ($self) = @_;
        return -1;
}


sub insert {
    my ($self, $itemNum, $gameLayerAsItem) = @_;
}


sub set {
    my ($self, $itemNum, $gameLayerAsItem) = @_;
}


sub setItemStateListener {
    my ($self, $iListener) = @_;
}


sub size {
    my ($self) = @_;
        return 0;
}


sub fireItemStateListener_j1 {
    my ($self, $gameLayerAsItem) = @_;
}


sub fireItemStateListener_j0 {
    my ($self) = @_;
}

sub fireItemStateListener {
    my ($invocant, @arguments) = @_;
    return fireItemStateListener_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return fireItemStateListener_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method fireItemStateListener takes " . scalar(@arguments) . " arguments";
}


sub hideNotify {
    my ($self) = @_;
}


sub keyPressed {
    my ($self, $keyCode) = @_;
}


sub keyReleased {
    my ($self, $keyCode) = @_;
}


sub keyRepeated {
    my ($self, $keyCode) = @_;
}


sub keyPressedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
}


sub keyReleasedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
}


sub showNotify {
    my ($self) = @_;
}


sub traverse {
    my ($self, $keyCode, $top, $bottom) = @_;
        return -1;
}


sub getTopVisibleIndex {
    my ($self, $top) = @_;
        return -1;
}


sub getBottomVisibleIndex {
    my ($self, $bottom) = @_;
        return -1;
}


sub getHeightToItem {
    my ($self, $itemIndex) = @_;
        return -1;
}


sub reset {
    my ($self) = @_;
}

use java::lang::Object ();
use org::allbinary::game::input::event::DownKeyEventListenerInterface ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
use org::allbinary::game::input::event::RawKeyEventListener ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

