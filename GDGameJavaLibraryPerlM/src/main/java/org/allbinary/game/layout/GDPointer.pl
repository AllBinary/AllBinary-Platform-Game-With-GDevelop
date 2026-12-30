# Generated Code Do Not Modify

package org::allbinary::game::layout::GDPointer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layout::GDPointer'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{visible} = 1;
    $self->{latestButton} = 1;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub watchButtons {
    my ($self) = @_;
}


sub recordButton {
    my ($self, $button) = @_;
        $self->{latestButton} = $button;
}


sub latestButton {
    my ($self) = @_;
        return $self->{latestButton};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layout::GDPointer::instance;
}


sub install {
    my ($class, $pointer) = @_;
        $org::allbinary::game::layout::GDPointer::instance = $pointer;
}


sub setVisible {
    my ($self, $show) = @_;
        if ($self->{visible} != $show) {
            $self->{visible} = $show;
            $self->updateCursor($show);
        }
}


sub updateCursor {
    my ($self, $show) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

