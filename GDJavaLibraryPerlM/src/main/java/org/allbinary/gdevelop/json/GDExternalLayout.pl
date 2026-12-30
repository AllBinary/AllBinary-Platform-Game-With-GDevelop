# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDExternalLayout;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{initialInstanceList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{associatedLayout} = undef unless exists $self->{associatedLayout};
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{name} = $jsonObject->getString($gdProjectStrings->{NAME});
        my $initialInstancesJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{INSTANCES});
        my $size = java::lang::Object::jstring_call($initialInstancesJSONArray, 'length');
        my $nextJSONObject = undef;
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $initialInstancesJSONArray->getJSONObject($index);
            $self->{initialInstanceList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDInitialInstance'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDInitialInstance'))->new($nextJSONObject));
        }
        $self->{associatedLayout} = $jsonObject->getString($gdProjectStrings->{ASSOCIATED_LAYOUT});
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::GDInitialInstance ();

1;

