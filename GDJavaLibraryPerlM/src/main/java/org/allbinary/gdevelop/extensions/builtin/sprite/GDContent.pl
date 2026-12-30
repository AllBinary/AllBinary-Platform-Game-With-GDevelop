# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::sprite::GDContent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{tilemapJsonFile} = undef unless exists $self->{tilemapJsonFile};
    $self->{tilesetJsonFile} = undef unless exists $self->{tilesetJsonFile};
    $self->{tilemapAtlasImage} = undef unless exists $self->{tilemapAtlasImage};
    $self->{displayMode} = undef unless exists $self->{displayMode};
    $self->{layerIndex} = 0 unless exists $self->{layerIndex};
    $self->{levelIndex} = 0 unless exists $self->{levelIndex};
    $self->{animationSpeedScale} = undef unless exists $self->{animationSpeedScale};
    $self->{animationFps} = undef unless exists $self->{animationFps};
    $self->{directionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $projectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        $self->{tilemapJsonFile} = $jsonObject->getString($projectStrings->{TILEMAP_JSON_FILE});
        $self->{tilesetJsonFile} = $jsonObject->getString($projectStrings->{TILESET_JSON_FILE});
        $self->{tilemapAtlasImage} = $jsonObject->getString($projectStrings->{TILEMAP_ATLAS_IMAGE});
        $self->{displayMode} = $jsonObject->getString($projectStrings->{DISPLAY_MODE});
        $self->{layerIndex} = $jsonObject->getInt($projectStrings->{LAYER_INDEX});
        my $levelIndex = 0;
        if ($jsonObject->has($projectStrings->{LEVEL_INDEX})) {
            $levelIndex = $jsonObject->getInt($projectStrings->{LEVEL_INDEX});
        }
        $self->{levelIndex} = $levelIndex;
        $self->{animationSpeedScale} = ("" . (java::lang::Object::jdouble_text($jsonObject->getDouble($projectStrings->{ANIMATION_SPEED_SCALE}))));
        $self->{animationFps} = ("" . (java::lang::Object::jdouble_text($jsonObject->getDouble($projectStrings->{ANIMATION_FPS}))));
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONObject ();

1;

