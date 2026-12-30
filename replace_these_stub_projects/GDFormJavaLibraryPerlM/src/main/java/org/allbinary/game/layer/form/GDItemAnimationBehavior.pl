# Generated Code Do Not Modify

package org::allbinary::game::layer::form::GDItemAnimationBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::GDAnimationBehaviorBase';


sub _init_fields {
    my ($self) = @_;
    $self->{gameKeyFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance();
    $self->{hasFocus} = 0 unless exists $self->{hasFocus};
}

sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'hasFocus'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub select {
    my ($self, $gameKey, $keyCode) = @_;
    return $self->SUPER::select(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::GameKey'))) && __PACKAGE__->can('SUPER::select');
        return 0;
}


sub onMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
    return $self->SUPER::onMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) && __PACKAGE__->can('SUPER::onMotionGestureEvent');
}


sub keyPressed {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyPressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyPressed');
}


sub isFocusable {
    my ($self) = @_;
    return $self->SUPER::isFocusable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isFocusable');
        return 1;
}


sub setFocus {
    my ($self, $hasFocus) = @_;
    return $self->SUPER::setFocus(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFocus');
        $self->{hasFocus} = $hasFocus;
}


sub hasFocus {
    my ($self) = @_;
    return $self->SUPER::hasFocus(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hasFocus');
        return $self->{hasFocus};
}


sub traverse {
    my ($self, $gameKeyCode, $top, $bottom, $action) = @_;
    return $self->SUPER::traverse(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::traverse');
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::GameKey ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
use org::allbinary::game::layer::GDAnimationBehaviorBase ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();

1;

