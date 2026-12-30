# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDResourceFolder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $RESOURCES = "Resources: ";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{resourceList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{name} = $jsonObject->getString($gdProjectStrings->{NAME});
        my $jsonArray = $jsonObject->getJSONArray($gdProjectStrings->{RESOURCES});
        my $size = java::lang::Object::jstring_call($jsonArray, 'length');
        my $nextJSONObject = undef;
        for (my $index = 0; $index < $size; $index++) {
            $nextJSONObject = $jsonArray->getJSONObject($index);
            $self->{resourceList}->add($nextJSONObject->getString($gdProjectStrings->{NAME}));
        }
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF(($org::allbinary::gdevelop::json::GDResourceFolder::RESOURCES // 'null') . $self->{resourceList}->size(), $self, $commonStrings->{CONSTRUCTOR});
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();

1;

