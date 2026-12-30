# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::resource::GDResource;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{kind} = undef unless exists $self->{kind};
    $self->{name} = undef unless exists $self->{name};
    $self->{metadata} = undef unless exists $self->{metadata};
    $self->{originName} = undef unless exists $self->{originName};
    $self->{originIdentifier} = undef unless exists $self->{originIdentifier};
    $self->{userAdded} = 0 unless exists $self->{userAdded};
    $self->{fileAsString} = undef unless exists $self->{fileAsString};
}


sub new {
    my ($class, $kind, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{kind} = $kind;
        $self->{name} = $jsonObject->getString($gdProjectStrings->{NAME});
        $self->{metadata} = $jsonObject->getString($gdProjectStrings->{METADATA});
        $self->{userAdded} = $jsonObject->getBoolean($gdProjectStrings->{USER_ADDED});
        if ($jsonObject->has($gdProjectStrings->{ORIGIN})) {
            my $originJSONObject = $jsonObject->getJSONObject($gdProjectStrings->{ORIGIN});
            $self->{originName} = $originJSONObject->getString($gdProjectStrings->{NAME});
            $self->{originIdentifier} = $originJSONObject->getString($gdProjectStrings->{IDENTIFIER});
        } else {
            $self->{originName} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING};
            $self->{originIdentifier} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING};
        }
        $self->{fileAsString} = $jsonObject->getString($gdProjectStrings->{FILE});
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::json::JSONObject ();

1;

