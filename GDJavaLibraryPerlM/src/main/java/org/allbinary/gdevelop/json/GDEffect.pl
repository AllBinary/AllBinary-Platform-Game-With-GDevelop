# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDEffect;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{effectType} = undef unless exists $self->{effectType};
    $self->{doubleParameterMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
    $self->{stringParameterMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
    $self->{booleanParameterMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{name} = $jsonObject->getString($gdProjectStrings->{NAME});
        $self->{effectType} = $jsonObject->getString($gdProjectStrings->{EFFECT_TYPE});
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::ABHashMap ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();

1;

