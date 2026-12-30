# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::sprite::GDPoint;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{automatic} = 0 unless exists $self->{automatic};
    $self->{x} = 0 unless exists $self->{x};
    $self->{y} = 0 unless exists $self->{y};
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $projectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{name} = $jsonObject->getString($projectStrings->{NAME});
        my $automatic = 0;
        if ($jsonObject->has($projectStrings->{AUTOMATIC})) {
            $automatic = $jsonObject->getBoolean($projectStrings->{AUTOMATIC});
        }
        $self->{automatic} = $automatic;
        $self->{x} = $jsonObject->getInt($projectStrings->{X});
        $self->{y} = $jsonObject->getInt($projectStrings->{Y});
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::json::JSONObject ();

1;

