# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::sprite::GDSpriteObject;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::GDObject';


sub _init_fields {
    my ($self) = @_;
    $self->{animationList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $projectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $jsonArray = $jsonObject->getJSONArray($projectStrings->{ANIMATIONS});
        my $size = java::lang::Object::jstring_call($jsonArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $self->{animationList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDAnimation'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDAnimation'))->new($jsonArray->getJSONObject($index)));
        }
    return $self;
}

use java::lang::Object ();
use org::allbinary::gdevelop::json::GDObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::sprite::GDAnimation ();

1;

