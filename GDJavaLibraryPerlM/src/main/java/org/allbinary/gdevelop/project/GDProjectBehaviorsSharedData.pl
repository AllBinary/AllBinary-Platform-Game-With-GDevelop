# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::project::GDProjectBehaviorsSharedData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_GDBEHAVIORSHAREDDATA, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::project::GDProjectBehaviorsSharedData'->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING}) };

sub _init_fields {
    my ($self) = @_;
    $self->{type} = undef unless exists $self->{type};
}


sub new {
    my ($class, $type) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{type} = $type;
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

