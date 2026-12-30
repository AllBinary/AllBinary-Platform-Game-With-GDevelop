# 
#Copyright (c) 2006 All Binary 
#All Rights Reserved. 
#Don't Duplicate or Distributed. 
#Trade Secret Information 
#For Internal Use Only 
#Confidential 
#Unpublished 
# 
#Created By: Travis Berthelot 
#Date: August 6, 2006 
# 
# 
#Modified By         When       ? 
#  
# Generated Code Do Not Modify

package org::allbinary::game::map::GDGeographicMap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap';


sub _init_fields {
    my ($self) = @_;
    $self->{map} = undef unless exists $self->{map};
    $self->{animationTileIndexArray} = undef unless exists $self->{animationTileIndexArray};
    $self->{startTimeFrameArray} = undef unless exists $self->{startTimeFrameArray};
    $self->{currentFrameArray} = undef unless exists $self->{currentFrameArray};
    $self->{animationArray} = undef unless exists $self->{animationArray};
}


sub new {
    my ($class, $tiledLayerFactoryInterface, $tileLayer, $cellTypeIdToGeographicMapCellType, $map, $tileSetImage, $geographicMapCellTypeFactory, $foregroundColor, $backgroundColor, $debugColor, $customMapGeneratorBaseFactory) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt($tileLayer->getId()), ("" . (($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt($tileLayer->getId()))), ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackFrictionProperties'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackFrictionProperties'))->new(0, 0), $foregroundColor, $backgroundColor, 0, 0, 0), ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0), $map->getTileWidth(), $map->getTileHeight(), int($map->getTileWidth() / 4), int($map->getTileHeight() / 4), $cellTypeIdToGeographicMapCellType, $tileLayer->getMapArray()), $tiledLayerFactoryInterface, ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory'))->new(), ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory'))->new(), $geographicMapCellTypeFactory, $customMapGeneratorBaseFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{map} = $map;
        my $tileList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->createAnimationTiles($tileList);
        my $size = $tileList->size();
        $self->{animationTileIndexArray} = [(0) x ($size)];
        $self->{startTimeFrameArray} = [(0) x ($size)];
        $self->{currentFrameArray} = [(0) x ($size)];
        $self->{animationArray} = [(undef) x ($size)];
        $self->setAnimations($tileList);
    return $self;
}


sub getMap {
    my ($self) = @_;
    return $self->SUPER::getMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMap');
        return $self->{map};
}


sub createAnimationTiles {
    my ($self, $tileList) = @_;
    return $self->SUPER::createAnimationTiles(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::createAnimationTiles');
        my $tileSetList = $self->{map}->getTileSets();
        my $size = $tileSetList->size();
        if ($size > 0) {
            my $tileSet = undef;
            my $tile = undef;
            my $animation = undef;
            my $tileCount = 0;
            for (my $index = 0; $index < $size; $index++) {
                $tileSet = $tileSetList->get($index);
                $tileCount = $tileSet->getTilecount();
                for (my $index2 = 0; $index2 < $tileCount; $index2++) {
                    $tile = $tileSet->getTile($index2);
                    $animation = $tile->getAnimation();
                    if (!java::lang::Object::jsame($animation, ($org::mapeditor::core::Animation::NULL_ANIMATION // java::lang::Object::jstatic('org::mapeditor::core::Animation', 'NULL_ANIMATION')))
            ) {
                        $tileList->add($tile);
                    }
                }
            }
        }
}


sub setAnimations {
    my ($self, $tileList) = @_;
    return $self->SUPER::setAnimations(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setAnimations');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
        if ($features->isFeature($openGLFeatureFactory->{OPENGL_2D_AND_3D}) || $features->isFeature($openGLFeatureFactory->{OPENGL_3D})) {
            return;
        }
        my $size = $tileList->size();
        my $animationTileIndex = 0;
        my $CREATING_ANIMATION_TILE = "Creating AnimationTile: ";
        my $tile = undef;
        my $animation = undef;
        my $allBinaryJ2METiledLayer = $self->getAllBinaryTiledLayer();
        my $tiledLayer = $allBinaryJ2METiledLayer->getTiledLayer();
        for (my $index = 0; $index < $size; $index++) {
            $tile = $tileList->get($index);
            $animationTileIndex = $tiledLayer->createAnimatedTile($tile->getId());
            $self->{logUtil}->putF(($CREATING_ANIMATION_TILE // 'null') . $animationTileIndex, $self, $self->{commonStrings}->{PROCESS});
            do { my $ja = $self->{animationArray}; my $ji = $index; $ja->[$ji] = ($animation = $tile->getAnimation()) };
            $self->{animationTileIndexArray}->[$index] = $animationTileIndex;
            $allBinaryJ2METiledLayer->updateCells(($self->{map}->getLayer(0))->getMapArray(), ($animation->getFrame()->get(0))->getTileid(), $animationTileIndex);
        }
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
        if ($features->isFeature($openGLFeatureFactory->{OPENGL_2D_AND_3D}) || $features->isFeature($openGLFeatureFactory->{OPENGL_3D})) {
            return;
        }
        my $startTime = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance()->{startTime};
        my $size = scalar(@{$self->{animationArray}});
        my $animation = undef;
        my $frame = undef;
        my $tiledLayer = ($self->getAllBinaryTiledLayer())->getTiledLayer();
        for (my $index = 0; $index < $size; $index++) {
            $animation = $self->{animationArray}->[$index];
            $frame = $animation->getFrame()->get($self->{currentFrameArray}->[$index]);
            if (do { use integer; $startTime - $self->{startTimeFrameArray}->[$index] } > $frame->getDuration()) {
                $self->{startTimeFrameArray}->[$index] = $startTime;
                $tiledLayer->setAnimatedTile($self->{animationTileIndexArray}->[$index], $frame->getTileid());
                if ((((($self->{currentFrameArray}->[$index] + 1) & 4294967295) ^ 2147483648) - 2147483648) < $animation->getFrame()->size()) {
                    (++$self->{currentFrameArray}->[$index] > 2147483647 && ($self->{currentFrameArray}->[$index] = -2147483648));
                } else {
                    $self->{currentFrameArray}->[$index] = 0;
                }
            }
        }
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        my $allBinaryTiledLayer = $self->getAllBinaryTiledLayer();
        my $lastHeight = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'))->getInstance()->getLastHeight();
        my $y = ((((((((-($lastHeight)) & 4294967295) ^ 2147483648) - 2147483648) + $allBinaryTiledLayer->getHeight()) & 4294967295) ^ 2147483648) - 2147483648);
        $allBinaryTiledLayer->setPosition(0, ((((-($y)) & 4294967295) ^ 2147483648) - 2147483648), $allBinaryTiledLayer->getZP());
}


# throws Exception
sub getCellPositionAtXY {
    my ($self, $x, $y) = @_;
    return $self->SUPER::getCellPositionAtXY(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getCellPositionAtXY');
        my $allBinaryTiledLayer = $self->getAllBinaryTiledLayer();
        return $self->SUPER::getCellPositionAtXY((((($x + $allBinaryTiledLayer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $allBinaryTiledLayer->getYP()) & 4294967295) ^ 2147483648) - 2147483648));
}


sub getCellPositionAtXYNoThrow {
    my ($self, $x, $y) = @_;
    return $self->SUPER::getCellPositionAtXYNoThrow(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getCellPositionAtXYNoThrow');
        my $allBinaryTiledLayer = $self->getAllBinaryTiledLayer();
        return $self->SUPER::getCellPositionAtXYNoThrow((((($x + $allBinaryTiledLayer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $allBinaryTiledLayer->getYP()) & 4294967295) ^ 2147483648) - 2147483648));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::TiledLayer ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::layer::AllBinaryJ2METiledLayer ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::AllBinaryTiledLayerFactoryInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackFrictionProperties ();
use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::mapeditor::core::Animation ();
# lazy: use org::mapeditor::core::Frame ();
# lazy: use org::mapeditor::core::Tile ();
# lazy: use org::mapeditor::core::TileLayer ();
# lazy: use org::mapeditor::core::TileSet ();
# lazy: use org::mapeditor::core::TiledMap ();

1;

