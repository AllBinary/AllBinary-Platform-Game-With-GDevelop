# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::resource::GDResourceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::json::resource::GDResourceFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{KIND} = "kind";
    $self->{IMAGE} = "image";
    $self->{AUDIO} = "audio";
    $self->{ATLAS} = "atlas";
    $self->{SPINE} = "spine";
    $self->{MODEL_3D} = "model3D";
    $self->{FONT} = "font";
    $self->{VIDEO} = "video";
    $self->{JSON} = "json";
    $self->{BITMAP_FONT} = "bitmapFont";
    $self->{TILE_MAP} = "tilemap";
    $self->{TILE_SET} = "tileset";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::gdevelop::json::resource::GDResourceFactory::instance;
}


sub get {
    my ($self, $kind) = @_;
        if (($self->{ATLAS} eq ($kind // "\x{110000}"))) {
            return $self->{ATLAS};
        }
        if (($self->{SPINE} eq ($kind // "\x{110000}"))) {
            return $self->{SPINE};
        }
        if (($self->{MODEL_3D} eq ($kind // "\x{110000}"))) {
            return $self->{MODEL_3D};
        }
        if (($kind cmp $self->{IMAGE}) == 0) {
            return $self->{IMAGE};
        } elsif (($kind cmp $self->{AUDIO}) == 0) {
            return $self->{AUDIO};
        } elsif (($kind cmp $self->{FONT}) == 0) {
            return $self->{FONT};
        } elsif (($kind cmp $self->{VIDEO}) == 0) {
            return $self->{VIDEO};
        } elsif (($kind cmp $self->{JSON}) == 0) {
            return $self->{JSON};
        } elsif (($kind cmp $self->{TILE_MAP}) == 0) {
            return $self->{TILE_MAP};
        } elsif (($kind cmp $self->{TILE_SET}) == 0) {
            return $self->{TILE_SET};
        } elsif (($kind cmp $self->{BITMAP_FONT}) == 0) {
            return $self->{BITMAP_FONT};
        } else {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($kind, $self, $commonStrings->{CONSTRUCTOR});
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $kind);
        }
}


sub create {
    my ($self, $jsonObject) = @_;
        my $kind = $self->get($jsonObject->getString($self->{KIND}));
        if (($kind // "\x{110000}") eq $self->{ATLAS} || ($kind // "\x{110000}") eq $self->{SPINE} || ($kind // "\x{110000}") eq $self->{MODEL_3D}) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDResource'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDResource'))->new($kind, $jsonObject);
        }
        if (($kind // "\x{110000}") eq $self->{IMAGE}) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDImageResource'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDImageResource'))->new($kind, $jsonObject);
        } elsif (($kind // "\x{110000}") eq $self->{AUDIO}) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDAudioResource'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDAudioResource'))->new($kind, $jsonObject);
        } elsif (($kind // "\x{110000}") eq $self->{FONT}) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDFontResource'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDFontResource'))->new($kind, $jsonObject);
        } elsif (($kind // "\x{110000}") eq $self->{VIDEO}) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDVideoResource'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDVideoResource'))->new($kind, $jsonObject);
        } elsif (($kind // "\x{110000}") eq $self->{JSON}) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDJsonResource'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDJsonResource'))->new($kind, $jsonObject);
        } elsif (($kind // "\x{110000}") eq $self->{TILE_MAP}) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDJsonResource'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDJsonResource'))->new($kind, $jsonObject);
        } elsif (($kind // "\x{110000}") eq $self->{TILE_SET}) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDJsonResource'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDJsonResource'))->new($kind, $jsonObject);
        } elsif (($kind // "\x{110000}") eq $self->{BITMAP_FONT}) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::resource::GDBitmapFontResource'} // java::lang::Object::jload('org::allbinary::gdevelop::json::resource::GDBitmapFontResource'))->new($kind, $jsonObject);
        } else {
            die java::lang::Throwable::jnew('java::lang::RuntimeException', $kind);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::resource::GDResource ();
# lazy: use org::allbinary::gdevelop::json::resource::GDBitmapFontResource ();
# lazy: use org::allbinary::gdevelop::json::resource::GDJsonResource ();
# lazy: use org::allbinary::gdevelop::json::resource::GDVideoResource ();
# lazy: use org::allbinary::gdevelop::json::resource::GDFontResource ();
# lazy: use org::allbinary::gdevelop::json::resource::GDAudioResource ();
# lazy: use org::allbinary::gdevelop::json::resource::GDImageResource ();

1;

