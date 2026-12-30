# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::sprite::GDSprite;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{hasCustomCollisionMask} = 0 unless exists $self->{hasCustomCollisionMask};
    $self->{imageAsString} = undef unless exists $self->{imageAsString};
    $self->{pointList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{originPoint} = undef unless exists $self->{originPoint};
    $self->{centerPoint} = undef unless exists $self->{centerPoint};
    $self->{polygon2dList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $projectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{hasCustomCollisionMask} = $jsonObject->getBoolean($projectStrings->{HAS_CUSTOM_COLLISION_MASK});
        $self->{imageAsString} = $jsonObject->getString($projectStrings->{IMAGE});
        my $jsonArray = $jsonObject->getJSONArray($projectStrings->{POINTS});
        my $size = java::lang::Object::jstring_call($jsonArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $self->{pointList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDPoint'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDPoint'))->new($jsonArray->getJSONObject($index)));
        }
        $self->{originPoint} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDPoint'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDPoint'))->new($jsonObject->getJSONObject($projectStrings->{ORIGIN_POINTS}));
        $self->{centerPoint} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDPoint'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDPoint'))->new($jsonObject->getJSONObject($projectStrings->{CENTER_POINTS}));
        my $polygon2dJSONArray = $jsonObject->getJSONArray($projectStrings->{CUSTOM_COLLISION_MASK});
        my $size2 = java::lang::Object::jstring_call($polygon2dJSONArray, 'length');
        for (my $index = 0; $index < $size2; $index++) {
            $self->{polygon2dList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDPolygon2d'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDPolygon2d'))->new($polygon2dJSONArray->getJSONArray($index)));
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::sprite::GDPoint ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::sprite::GDPolygon2d ();

1;

