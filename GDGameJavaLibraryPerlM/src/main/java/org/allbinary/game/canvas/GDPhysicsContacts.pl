# Generated Code Do Not Modify

# Preserve contacts that begin and end between two GDevelop event passes. 
package org::allbinary::game::canvas::GDPhysicsContacts;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{previous} = 'java::util::IdentityHashMap'->new();
    $self->{current} = 'java::util::IdentityHashMap'->new();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub begin {
    my ($self, $body) = @_;
        $self->{previous}->clear();
        for (my $edge = $body->getContactList(); defined($edge); $edge = $edge->{next}) {
            if ($edge->{contact}->isTouching()) {
                $self->{previous}->put($edge->{other}, 1);
            }
        }
        $self->{current}->clear();
}


sub sample {
    my ($self, $body) = @_;
        for (my $edge = $body->getContactList(); defined($edge); $edge = $edge->{next}) {
            if ($edge->{contact}->isTouching()) {
                $self->{current}->put($edge->{other}, 1);
            }
        }
}


sub touching {
    my ($self, $other, $started) = @_;
        return $self->{current}->containsKey($other) && (!($started) || !($self->{previous}->containsKey($other)));
}

use java::lang::Object ();
use java::util::IdentityHashMap ();
# lazy: use org::jbox2d::dynamics::Body ();
# lazy: use org::jbox2d::dynamics::contacts::ContactEdge ();

1;

