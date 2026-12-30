# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::resource::GDAudioResource;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::json::resource::GDResource';


sub _init_fields {
    my ($self) = @_;
    $self->{preloadAsSound} = 0 unless exists $self->{preloadAsSound};
    $self->{preloadAsMusic} = 0 unless exists $self->{preloadAsMusic};
}


sub new {
    my ($class, $kind, $jsonObject) = @_;
    my $self = $class->SUPER::new($kind, $jsonObject);
    _init_fields($self);
        # super(...) made $self above
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{preloadAsSound} = $jsonObject->has($gdProjectStrings->{PRELOAD_AS_SOUND}) && $jsonObject->getBoolean($gdProjectStrings->{PRELOAD_AS_SOUND});
        $self->{preloadAsMusic} = $jsonObject->has($gdProjectStrings->{PRELOAD_AS_MUSIC}) && $jsonObject->getBoolean($gdProjectStrings->{PRELOAD_AS_MUSIC});
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::json::JSONObject ();
use org::allbinary::gdevelop::json::resource::GDResource ();

1;

