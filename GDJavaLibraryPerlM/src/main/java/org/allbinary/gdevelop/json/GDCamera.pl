# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDCamera;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{defaultSize} = 0 unless exists $self->{defaultSize};
    $self->{defaultViewport} = 0 unless exists $self->{defaultViewport};
    $self->{x1} = 0.0 unless exists $self->{x1};
    $self->{y1} = 0.0 unless exists $self->{y1};
    $self->{x2} = 0.0 unless exists $self->{x2};
    $self->{y2} = 0.0 unless exists $self->{y2};
    $self->{width} = 0.0 unless exists $self->{width};
    $self->{height} = 0.0 unless exists $self->{height};
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{defaultSize} = $jsonObject->getBoolean($gdProjectStrings->{DEFAULT_SIZE});
        $self->{defaultViewport} = $jsonObject->getBoolean($gdProjectStrings->{DEFAULT_VIEWPORT});
        $self->{width} = $jsonObject->getDouble($gdProjectStrings->{WIDTH});
        $self->{height} = $jsonObject->getDouble($gdProjectStrings->{HEIGHT});
        $self->{x1} = $jsonObject->getDouble($gdProjectStrings->{VIEWPORT_LEFT});
        $self->{y1} = $jsonObject->getDouble($gdProjectStrings->{VIEWPORT_TOP});
        $self->{x2} = $jsonObject->getDouble($gdProjectStrings->{VIEWPORT_RIGHT});
        $self->{y2} = $jsonObject->getDouble($gdProjectStrings->{VIEWPORT_BOTTOM});
    return $self;
}

use java::lang::Object ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();

1;

