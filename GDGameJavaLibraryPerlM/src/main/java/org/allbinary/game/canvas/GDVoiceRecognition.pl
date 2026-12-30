# Generated Code Do Not Modify

# The host decides whether and how to provide speech recognition. 
package org::allbinary::game::canvas::GDVoiceRecognition;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{status} = "";
    $self->{error} = "";
    $self->{result} = "";
    $self->{success} = 0 unless exists $self->{success};
    $self->{failed} = 0 unless exists $self->{failed};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub listen {
    my ($self, $language) = @_;
        $self->reject("Speech recognition unavailable");
}


sub begin {
    my ($self, $message) = @_;
        $self->{success} = 0;
        $self->{failed} = 0;
        $self->{error} = "";
        $self->{result} = "";
        $self->{status} = $message;
}


sub reject {
    my ($self, $message) = @_;
        $self->begin($message);
        $self->{error} = $message;
        $self->{failed} = 1;
}


sub recognized {
    my ($self, $text) = @_;
        $self->begin("Recognized");
        $self->{result} = $text;
        $self->{success} = 1;
}


sub success {
    my ($self) = @_;
        return $self->{success};
}


sub failed {
    my ($self) = @_;
        return $self->{failed};
}


sub status {
    my ($self) = @_;
        return $self->{status};
}


sub error {
    my ($self) = @_;
        return $self->{error};
}


sub result {
    my ($self) = @_;
        return $self->{result};
}

use java::lang::Object ();

1;

