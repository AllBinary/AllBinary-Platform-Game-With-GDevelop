# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDForEachChildVariableEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::event::builtin::GDStandardEvent';


sub _init_fields {
    my ($self) = @_;
    $self->{valueIteratorVariableName} = undef unless exists $self->{valueIteratorVariableName};
    $self->{keyIteratorVariableName} = undef unless exists $self->{keyIteratorVariableName};
    $self->{iterableVariableName} = undef unless exists $self->{iterableVariableName};
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{valueIteratorVariableName} = $jsonObject->getString($gdProjectStrings->{VALUE_ITERATOR_VARIABLE_NAME});
        $self->{keyIteratorVariableName} = $jsonObject->getString($gdProjectStrings->{KEY_ITERATOR_VARIABLE_NAME});
        $self->{iterableVariableName} = $jsonObject->getString($gdProjectStrings->{ITERABLE_VARIABLE_NAME});
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::event::GDEvent ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
use org::allbinary::gdevelop::json::event::builtin::GDStandardEvent ();

1;

