# Generated Code Do Not Modify

# Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
package org::allbinary::game::canvas::GDRelativePointer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $DEFAULT_TOUCH_SPEED = 2.0;

sub _init_fields {
    my ($self) = @_;
    $self->{active} = 0 unless exists $self->{active};
    $self->{contact} = 0 unless exists $self->{contact};
    $self->{releaseWithContact} = 0 unless exists $self->{releaseWithContact};
    $self->{contactId} = 0 unless exists $self->{contactId};
    $self->{x} = 0 unless exists $self->{x};
    $self->{y} = 0 unless exists $self->{y};
    $self->{sampled} = 0 unless exists $self->{sampled};
    $self->{dx} = 0.0 unless exists $self->{dx};
    $self->{dy} = 0.0 unless exists $self->{dy};
    $self->{touchSpeed} = $org::allbinary::game::canvas::GDRelativePointer::DEFAULT_TOUCH_SPEED;
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub active {
    my ($self) = @_;
        return $self->{active};
}


sub request {
    my ($self, $mouseX, $mouseY) = @_;
        if ($self->{active}) {
            return;
        }
        $self->{active} = 1;
        $self->{releaseWithContact} = $self->{contact};
        if (!($self->{contact})) {
            $self->{x} = $mouseX;
            $self->{y} = $mouseY;
        }
        $self->{sampled} = 1;
        $self->{dx} = 0.0;
        $self->{dy} = 0.0;
}


sub exit {
    my ($self) = @_;
        $self->{active} = 0;
        $self->{releaseWithContact} = 0;
        $self->{dx} = 0.0;
        $self->{dy} = 0.0;
}


sub reset {
    my ($self) = @_;
        $self->exit();
        $self->{contact} = 0;
        $self->{sampled} = 0;
        $self->{touchSpeed} = $org::allbinary::game::canvas::GDRelativePointer::DEFAULT_TOUCH_SPEED;
}


sub pressed {
    my ($self, $id, $point) = @_;
        if ($self->{contact} && $self->{contactId} != $id) {
            return;
        }
        $self->{contact} = 1;
        $self->{contactId} = $id;
        $self->{x} = $point->getX();
        $self->{y} = $point->getY();
        $self->{sampled} = 1;
}


sub moved {
    my ($self, $id, $point, $ended) = @_;
        if (!($self->{contact}) || $id != $self->{contactId}) {
            return;
        }
        if ($self->{active}) {
            $self->{dx} += ((((($point->getX() - $self->{x}) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{touchSpeed};
            $self->{dy} += ((((($point->getY() - $self->{y}) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{touchSpeed};
        }
        $self->{x} = $point->getX();
        $self->{y} = $point->getY();
        $self->{sampled} = 1;
        if ($ended) {
            $self->{contact} = 0;
            if ($self->{releaseWithContact}) {
                $self->exit();
            }
        }
}


sub hover {
    my ($self, $mouseX, $mouseY) = @_;
        if (!($self->{active}) || $self->{contact} || $self->{sampled}) {
            return;
        }
        $self->{dx} += (((($mouseX - $self->{x}) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{dy} += (((($mouseY - $self->{y}) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{x} = $mouseX;
        $self->{y} = $mouseY;
        $self->{sampled} = 1;
}


sub finishFrame {
    my ($self) = @_;
        $self->{sampled} = 0;
        $self->{dx} = 0.0;
        $self->{dy} = 0.0;
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::GPoint ();

1;

