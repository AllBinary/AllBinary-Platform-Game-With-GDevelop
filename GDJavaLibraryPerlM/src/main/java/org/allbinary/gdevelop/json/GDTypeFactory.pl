# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::json::GDTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{STRING} = "String";
    $self->{NUMBER} = "Number";
    $self->{BOOLEAN} = "Boolean";
    $self->{STRUCTURE} = "Structure";
    $self->{ARRAY} = "Array";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::gdevelop::json::GDTypeFactory::instance;
}


sub get {
    my ($self, $type) = @_;
        if (($self->{STRING} cmp $type) == 0) {
            return $self->{STRING};
        } elsif (($self->{NUMBER} cmp $type) == 0) {
            return $self->{NUMBER};
        } elsif (($self->{BOOLEAN} cmp $type) == 0) {
            return $self->{BOOLEAN};
        } elsif (($self->{STRUCTURE} cmp $type) == 0) {
            return $self->{STRUCTURE};
        } elsif (($self->{ARRAY} cmp $type) == 0) {
            return $self->{ARRAY};
        }
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING};
}


sub isPrimitive {
    my ($self, $type) = @_;
        if ($self->{STRING} eq ($type // "\x{110000}")) {
            return 1;
        } elsif ($self->{NUMBER} eq ($type // "\x{110000}")) {
            return 1;
        } elsif ($self->{BOOLEAN} eq ($type // "\x{110000}")) {
            return 1;
        }
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

