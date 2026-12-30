# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::sprite::GDTileMapObject;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::GDObject';


sub _init_fields {
    my ($self) = @_;
    $self->{content} = undef unless exists $self->{content};
}


sub new {
    my ($class, $type, $jsonObject) = @_;
    my $self = $class->SUPER::new($type, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $projectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $contentJSONObject = $jsonObject->getJSONObject($projectStrings->{CONTENT});
        $self->{content} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDContent'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDContent'))->new($contentJSONObject);
    return $self;
}

use java::lang::Object ();
use org::allbinary::gdevelop::json::GDObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::sprite::GDContent ();

1;

