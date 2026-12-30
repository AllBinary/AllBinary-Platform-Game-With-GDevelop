# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDRepeatEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::event::builtin::GDStandardEvent';


sub _init_fields {
    my ($self) = @_;
    $self->{repeatNumberExpression} = undef unless exists $self->{repeatNumberExpression};
    $self->{repeatNumberExpressionSelected} = 0;
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{repeatNumberExpression} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::event::GDExpression'} // java::lang::Object::jload('org::allbinary::gdevelop::json::event::GDExpression'))->new($jsonObject->getString($gdProjectStrings->{REPEAT_EXPRESSION}));
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::event::GDExpression ();
# lazy: use org::json::JSONObject ();
use org::allbinary::gdevelop::json::event::builtin::GDStandardEvent ();

1;

