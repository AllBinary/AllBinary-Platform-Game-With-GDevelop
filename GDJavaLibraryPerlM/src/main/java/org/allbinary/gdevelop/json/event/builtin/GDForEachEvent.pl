# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDForEachEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::event::builtin::GDStandardEvent';


sub _init_fields {
    my ($self) = @_;
    $self->{objectsToPickExpression} = undef unless exists $self->{objectsToPickExpression};
    $self->{objectsToPickSelected} = 0 unless exists $self->{objectsToPickSelected};
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        $self->{objectsToPickExpression} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::GDExpression'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::GDExpression'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        $self->{objectsToPickSelected} = 0;
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::event::GDExpression ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::json::JSONObject ();
use org::allbinary::gdevelop::json::event::builtin::GDStandardEvent ();

1;

