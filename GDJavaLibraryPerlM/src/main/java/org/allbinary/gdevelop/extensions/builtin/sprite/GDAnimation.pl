# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::sprite::GDAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{useMultipleDirections} = 0 unless exists $self->{useMultipleDirections};
    $self->{directionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $projectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{name} = $jsonObject->getString($projectStrings->{NAME});
        $self->{useMultipleDirections} = $jsonObject->getBoolean($projectStrings->{USE_MULTIPLE_DIRECTIONS});
        my $jsonArray = $jsonObject->getJSONArray($projectStrings->{DIRECTIONS});
        my $size = java::lang::Object::jstring_call($jsonArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $self->{directionList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDDirection'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDDirection'))->new($jsonArray->getJSONObject($index)));
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::sprite::GDDirection ();

1;

