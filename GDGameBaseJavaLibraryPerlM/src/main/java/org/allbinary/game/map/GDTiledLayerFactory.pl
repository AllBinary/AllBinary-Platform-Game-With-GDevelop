# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify

package org::allbinary::game::map::GDTiledLayerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::graphics::geography::map::racetrack::AllBinaryTiledLayerFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{tileLayer} = undef unless exists $self->{tileLayer};
    $self->{map} = undef unless exists $self->{map};
    $self->{tileSetImage} = undef unless exists $self->{tileSetImage};
    $self->{debugColor} = undef unless exists $self->{debugColor};
    $self->{useAsMiniAllBinaryTiledLayerLateInit} = undef unless exists $self->{useAsMiniAllBinaryTiledLayerLateInit};
}


sub new {
    my ($class, $tileLayer, $cellTypeIdToGeographicMapCellType, $map, $tileSetImage, $debugColor) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{tileLayer} = $tileLayer;
        $self->{map} = $map;
        $self->{tileSetImage} = $tileSetImage;
        $self->{debugColor} = $debugColor;
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $raceTrackInfo, $raceTrackData) = @_;
        $self->{useAsMiniAllBinaryTiledLayerLateInit} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::PlacementAllBinaryJ2METiledLayer'} // java::lang::Object::jload('org::allbinary::game::layer::PlacementAllBinaryJ2METiledLayer'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(-1), ($java::lang::Object::jloaded{'javax::microedition::lcdui::game::TiledLayer'} // java::lang::Object::jload('javax::microedition::lcdui::game::TiledLayer'))->new($self->{map}->getWidth(), $self->{map}->getHeight(), $self->{tileSetImage}, ($self->{map}->getTileWidth()), ($self->{map}->getTileHeight())), $self->{tileLayer}->getMapArray(), int($self->{debugColor} // java::lang::Object::jnpe()));
        return $self->{useAsMiniAllBinaryTiledLayerLateInit};
}


# throws Exception
sub getMiniInstance {
    my ($self, $raceTrackData) = @_;
        return $self->{useAsMiniAllBinaryTiledLayerLateInit};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::TiledLayer ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::layer::PlacementAllBinaryJ2METiledLayer ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
use org::allbinary::media::graphics::geography::map::racetrack::AllBinaryTiledLayerFactoryInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo ();
# lazy: use org::mapeditor::core::TileLayer ();
# lazy: use org::mapeditor::core::TiledMap ();

1;

