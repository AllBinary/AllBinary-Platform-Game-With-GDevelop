# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDVariable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{type} = undef unless exists $self->{type};
    $self->{string} = undef unless exists $self->{string};
    $self->{value} = 0.0 unless exists $self->{value};
    $self->{boolValue} = 0 unless exists $self->{boolValue};
    $self->{childVariableMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
    $self->{childVariableList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $typeFactory = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDTypeFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDTypeFactory'))->getInstance();
        $self->{type} = $typeFactory->get($jsonObject->getString($gdProjectStrings->{TYPE}));
        my $string = undef;
        my $value = 0.0;
        my $boolValue = 0;
        if ($typeFactory->isPrimitive($self->{type})) {
            if (($self->{type} // "\x{110000}") eq ($typeFactory->{STRING} // "\x{110000}")) {
                $string = $jsonObject->getString($gdProjectStrings->{VALUE});
                $value = 0.0;
                $boolValue = 0;
            } elsif (($self->{type} // "\x{110000}") eq ($typeFactory->{NUMBER} // "\x{110000}")) {
                $string = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
                $value = $jsonObject->getDouble($gdProjectStrings->{VALUE});
                $boolValue = 0;
            } elsif (($self->{type} // "\x{110000}") eq ($typeFactory->{BOOLEAN} // "\x{110000}")) {
                $string = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
                $value = 0.0;
                $boolValue = $jsonObject->getBoolean($gdProjectStrings->{VALUE});
            } else {
                $string = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
                $value = 0.0;
                $boolValue = 0;
            }
        } else {
            $string = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            $value = 0.0;
            $boolValue = 0;
            if ($jsonObject->has($gdProjectStrings->{CHILDREN})) {
                my $variableJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{CHILDREN});
                my $size = java::lang::Object::jstring_call($variableJSONArray, 'length');
                my $childJSONObject = undef;
                for (my $index = 0; $index < $size; $index++) {
                    $childJSONObject = $variableJSONArray->getJSONObject($index);
                    if (($self->{type} // "\x{110000}") eq ($typeFactory->{STRUCTURE} // "\x{110000}")) {
                        $self->{childVariableMap}->put($childJSONObject->getString($gdProjectStrings->{NAME}), 'org::allbinary::gdevelop::json::GDVariable'->new($childJSONObject));
                    } elsif (($self->{type} // "\x{110000}") eq ($typeFactory->{ARRAY} // "\x{110000}")) {
                        $self->{childVariableList}->add('org::allbinary::gdevelop::json::GDVariable'->new($childJSONObject));
                    }
                }
            }
        }
        $self->{string} = $string;
        $self->{value} = $value;
        $self->{boolValue} = $boolValue;
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::ABHashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::GDTypeFactory ();

1;

