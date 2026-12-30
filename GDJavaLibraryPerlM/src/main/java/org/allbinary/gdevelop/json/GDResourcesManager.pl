# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDResourcesManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_GDRESOURCEMANAGER, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::json::GDResourcesManager'->new(($org::json::JSONObject::NULL_JSONOBJECT // java::lang::Object::jstatic('org::json::JSONObject', 'NULL_JSONOBJECT'))) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{RESOURCES} = "GDResources: ";
    $self->{resourceList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (java::lang::Object::jsame($jsonObject, ($org::json::JSONObject::NULL_JSONOBJECT // java::lang::Object::jstatic('org::json::JSONObject', 'NULL_JSONOBJECT')))
            ) {
        } else {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
            my $resourceFactory = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDResourceFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDResourceFactory'))->getInstance();
            my $conditionJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{RESOURCES});
            my $size = java::lang::Object::jstring_call($conditionJSONArray, 'length');
            my $nextJSONObject = undef;
            for (my $index = 0; $index < $size; $index++) {
                $nextJSONObject = $conditionJSONArray->getJSONObject($index);
                $self->{resourceList}->add($resourceFactory->create($nextJSONObject));
            }
            $self->{logUtil}->putF(($self->{RESOURCES} // 'null') . $self->{resourceList}->size(), $self, $commonStrings->{CONSTRUCTOR});
        }
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::gdevelop::json::resource::GDResourceFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();

1;

