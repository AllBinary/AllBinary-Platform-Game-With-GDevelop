# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDObjectFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::json::GDObjectFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{SPRITE} = "Sprite";
    $self->{TILE_MAP} = "TileMap::TileMap";
    $self->{PARTICLE_SYSTEM_PARTICLE_EMITTER} = "ParticleSystem::ParticleEmitter";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::gdevelop::json::GDObjectFactory::instance;
}


sub create {
    my ($self, $jsonObject) = @_;
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $type = $jsonObject->getString($gdProjectStrings->{TYPE});
        if (($type cmp $self->{SPRITE}) == 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDSpriteObject'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDSpriteObject'))->new($self->{SPRITE}, $jsonObject);
        } elsif (($type cmp $self->{PARTICLE_SYSTEM_PARTICLE_EMITTER}) == 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDParticleSystemParticleEmitterObject'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDParticleSystemParticleEmitterObject'))->new($self->{PARTICLE_SYSTEM_PARTICLE_EMITTER}, $jsonObject);
        } elsif (($type cmp $self->{TILE_MAP}) == 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::sprite::GDTileMapObject'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::sprite::GDTileMapObject'))->new($self->{TILE_MAP}, $jsonObject);
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDObject'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDObject'))->new($type, $jsonObject);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::sprite::GDParticleSystemParticleEmitterObject ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::sprite::GDSpriteObject ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::sprite::GDTileMapObject ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::gdevelop::json::GDObject ();

1;

