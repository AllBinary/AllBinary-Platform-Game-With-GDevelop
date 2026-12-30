# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::resource::GDVideoResource;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::resource::GDResource';



sub new {
    my ($class, $kind, $jsonObject) = @_;
    my $self = $class->SUPER::new($kind, $jsonObject);
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::json::JSONObject ();
use org::allbinary::gdevelop::json::resource::GDResource ();

1;

