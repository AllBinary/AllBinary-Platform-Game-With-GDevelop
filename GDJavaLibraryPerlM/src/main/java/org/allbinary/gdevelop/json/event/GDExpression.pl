# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::GDExpression;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{plainString} = undef unless exists $self->{plainString};
}


sub new {
    my ($class, $plainString) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{plainString} = $plainString;
    return $self;
}


sub toString {
    my ($self) = @_;
        return $self->{plainString};
}

use java::lang::Object ();

1;

