# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDObject;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{jsonObject} = undef unless exists $self->{jsonObject};
    $self->{type} = undef unless exists $self->{type};
    $self->{name} = undef unless exists $self->{name};
    $self->{tags} = undef unless exists $self->{tags};
    $self->{variableList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{effectsList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{behaviorContentList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{jsonObject} = $jsonObject;
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{type} = $type;
        $self->{name} = $jsonObject->getString($gdProjectStrings->{NAME});
        if ($jsonObject->has($gdProjectStrings->{TAGS})) {
            $self->{tags} = $jsonObject->getString($gdProjectStrings->{TAGS});
        } else {
            $self->{tags} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        }
        my $variableJSONArray = ($jsonObject->has($gdProjectStrings->{VARIABLES}) ? $jsonObject->getJSONArray($gdProjectStrings->{VARIABLES}) : ($java::lang::Object::jloaded{'org::json::JSONArray'} // java::lang::Object::jload('org::json::JSONArray'))->new());
        my $size = java::lang::Object::jstring_call($variableJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $self->{variableList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDVariable'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDVariable'))->new($variableJSONArray->getJSONObject($index)));
        }
        if ($jsonObject->has($gdProjectStrings->{EFFECTS})) {
            my $effectsJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{EFFECTS});
            $size = java::lang::Object::jstring_call($effectsJSONArray, 'length');
            for (my $index = 0; $index < $size; $index++) {
                $self->{effectsList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDEffect'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDEffect'))->new($effectsJSONArray->getJSONObject($index)));
            }
        }
        my $behaviorsJSONArray = ($jsonObject->has($gdProjectStrings->{BEHAVIORS}) ? $jsonObject->getJSONArray($gdProjectStrings->{BEHAVIORS}) : ($java::lang::Object::jloaded{'org::json::JSONArray'} // java::lang::Object::jload('org::json::JSONArray'))->new());
        $size = java::lang::Object::jstring_call($behaviorsJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $self->{behaviorContentList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDBehavior'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDBehavior'))->new($behaviorsJSONArray->getJSONObject($index)));
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::GDVariable ();
# lazy: use org::allbinary::gdevelop::json::GDEffect ();
# lazy: use org::allbinary::gdevelop::json::GDBehavior ();

1;

