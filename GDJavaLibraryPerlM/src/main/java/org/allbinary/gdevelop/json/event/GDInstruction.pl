# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::GDInstruction;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{typeValue} = undef unless exists $self->{typeValue};
    $self->{parametersExpressionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $typeJSONObject = $jsonObject->getJSONObject($gdProjectStrings->{TYPE});
        $self->{typeValue} = $typeJSONObject->getString($gdProjectStrings->{VALUE});
        my $expressionJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{PARAMETERS});
        my $size = java::lang::Object::jstring_call($expressionJSONArray, 'length');
        for (my $index = 0; $index < $size; $index++) {
            $self->{parametersExpressionList}->add(($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::GDExpression'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::GDExpression'))->new($expressionJSONArray->getString($index)));
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::event::GDExpression ();

1;

