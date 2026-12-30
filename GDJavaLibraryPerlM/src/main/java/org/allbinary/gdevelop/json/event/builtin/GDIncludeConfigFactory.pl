# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDIncludeConfigFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::json::event::builtin::GDIncludeConfigFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{INCLUDE_ALL} = 0;
    $self->{INCLUDE_EVENTS_GROUP} = 1;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::gdevelop::json::event::builtin::GDIncludeConfigFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

