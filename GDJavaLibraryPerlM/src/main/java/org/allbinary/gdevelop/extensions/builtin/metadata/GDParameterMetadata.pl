# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{type} = undef unless exists $self->{type};
    $self->{supplementaryInformation} = undef unless exists $self->{supplementaryInformation};
    $self->{optional} = 0 unless exists $self->{optional};
    $self->{description} = undef unless exists $self->{description};
    $self->{codeOnly} = 0 unless exists $self->{codeOnly};
    $self->{longDescription} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{defaultValue} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class, $type, $supplementaryInformation, $optional, $description, $codeOnly) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{type} = $type;
        $self->{supplementaryInformation} = $supplementaryInformation;
        $self->{optional} = $optional;
        $self->{description} = $description;
        $self->{codeOnly} = $codeOnly;
    return $self;
}


sub setLongDescription {
    my ($self, $longDescription) = @_;
        $self->{longDescription} = $longDescription;
        return $self;
}


sub setDefaultValue {
    my ($self, $defaultValue) = @_;
        $self->{defaultValue} = $defaultValue;
        return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

