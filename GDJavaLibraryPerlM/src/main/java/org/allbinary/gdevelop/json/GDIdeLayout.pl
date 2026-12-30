# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDIdeLayout;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{editorSettings} = undef unless exists $self->{editorSettings};
    $self->{objectsGroups} = undef unless exists $self->{objectsGroups};
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{editorSettings} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDEditorSettings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDEditorSettings'))->new($jsonObject->getJSONObject($gdProjectStrings->{EDITOR_SETTINGS}));
        $self->{objectsGroups} = $jsonObject->getJSONArray($gdProjectStrings->{OBJECT_GROUPS});
    return $self;
}

use java::lang::Object ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::GDEditorSettings ();

1;

