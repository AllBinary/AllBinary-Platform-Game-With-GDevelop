# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::resource::GDJsonResource;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::resource::GDResource';


sub _init_fields {
    my ($self) = @_;
    $self->{disablePreload} = 0 unless exists $self->{disablePreload};
}


sub new {
    my ($class, $kind, $jsonObject) = @_;
    my $self = $class->SUPER::new($kind, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{disablePreload} = $jsonObject->getBoolean($gdProjectStrings->{DISABLE_PRELOAD});
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::json::JSONObject ();
use org::allbinary::gdevelop::json::resource::GDResource ();

1;

