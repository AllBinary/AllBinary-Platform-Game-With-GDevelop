# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDInitialInstance;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{numberPropertiesMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
    $self->{stringPropertiesMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
    $self->{name} = undef unless exists $self->{name};
    $self->{x} = 0.0 unless exists $self->{x};
    $self->{y} = 0.0 unless exists $self->{y};
    $self->{angle} = 0.0 unless exists $self->{angle};
    $self->{zOrder} = 0 unless exists $self->{zOrder};
    $self->{layer} = undef unless exists $self->{layer};
    $self->{personalizedSize} = 0 unless exists $self->{personalizedSize};
    $self->{width} = 0.0 unless exists $self->{width};
    $self->{height} = 0.0 unless exists $self->{height};
    $self->{initialVariableList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{persistentUuid} = undef unless exists $self->{persistentUuid};
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{name} = $jsonObject->getString($gdProjectStrings->{NAME});
        $self->{x} = $jsonObject->getDouble($gdProjectStrings->{X});
        $self->{y} = $jsonObject->getDouble($gdProjectStrings->{Y});
        $self->{angle} = $jsonObject->getDouble($gdProjectStrings->{ANGLE});
        $self->{zOrder} = $jsonObject->getInt($gdProjectStrings->{Z_ORDER});
        $self->{personalizedSize} = $jsonObject->getBoolean($gdProjectStrings->{CUSTOM_SIZE});
        $self->{layer} = $jsonObject->getString($gdProjectStrings->{LAYER});
        $self->{width} = ($self->{personalizedSize} || $jsonObject->has($gdProjectStrings->{WIDTH}) ? $jsonObject->getDouble($gdProjectStrings->{WIDTH}) : 0);
        $self->{height} = ($self->{personalizedSize} || $jsonObject->has($gdProjectStrings->{HEIGHT}) ? $jsonObject->getDouble($gdProjectStrings->{HEIGHT}) : 0);
        $self->{persistentUuid} = ($jsonObject->has($gdProjectStrings->{PERSISTED_UUID}) ? $jsonObject->getString($gdProjectStrings->{PERSISTED_UUID}) : "");
        my $numberPropertiesJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{NUMBER_PROPERTIES});
        my $size = java::lang::Object::jstring_call($numberPropertiesJSONArray, 'length');
        my $nextJSONObject = undef;
        my $name = undef;
        my $valueAsDouble = undef;
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $numberPropertiesJSONArray->getJSONObject($index);
            $name = $nextJSONObject->getString($gdProjectStrings->{NAME});
            $valueAsDouble = $nextJSONObject->getDouble($gdProjectStrings->{VALUE});
            $self->{numberPropertiesMap}->put($name, $valueAsDouble);
        }
        my $stringPropertiesJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{STRING_PROPERTIES});
        $size = java::lang::Object::jstring_call($stringPropertiesJSONArray, 'length');
        my $value = undef;
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $stringPropertiesJSONArray->getJSONObject($index);
            $name = $nextJSONObject->getString($gdProjectStrings->{NAME});
            $value = $nextJSONObject->getString($gdProjectStrings->{VALUE});
            $self->{stringPropertiesMap}->put($name, $value);
        }
        my $variableJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{INITIAL_VARIABLE});
        $size = java::lang::Object::jstring_call($variableJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $self->{initialVariableList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDVariable'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDVariable'))->new($variableJSONArray->getJSONObject($index)));
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::ABHashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::GDVariable ();

1;

