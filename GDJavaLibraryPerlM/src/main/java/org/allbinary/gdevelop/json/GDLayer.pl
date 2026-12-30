# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::GDLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{isVisible} = 0 unless exists $self->{isVisible};
    $self->{isLightingLayer} = 0 unless exists $self->{isLightingLayer};
    $self->{followBaseLayerCamera} = 0 unless exists $self->{followBaseLayerCamera};
    $self->{ambientLightBasicColor} = undef unless exists $self->{ambientLightBasicColor};
    $self->{cameraList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{effectsList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class, $jsonObject) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gdProjectStrings = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::json::GDProjectStrings'} // java::lang::Object::jload('org::allbinary::gdevelop::json::GDProjectStrings'))->getInstance();
        my $name = undef;
        if ($jsonObject->has($gdProjectStrings->{NAME})) {
            $name = $jsonObject->getString($gdProjectStrings->{NAME});
        } else {
            $name = sprintf("%x", (java::lang::Object::jhash($self)) & 4294967295);
        }
        $self->{name} = $name;
        my $isVisible = 0;
        if ($jsonObject->has($gdProjectStrings->{VISIBILITY})) {
            $isVisible = $jsonObject->getBoolean($gdProjectStrings->{VISIBILITY});
        } else {
            $isVisible = 0;
        }
        $self->{isVisible} = $isVisible;
        my $isLightingLayer = 0;
        if ($jsonObject->has($gdProjectStrings->{IS_LIGHTING_LAYER})) {
            $isLightingLayer = $jsonObject->getBoolean($gdProjectStrings->{IS_LIGHTING_LAYER});
        } else {
            $isLightingLayer = 0;
        }
        $self->{isLightingLayer} = $isLightingLayer;
        my $followBaseLayerCamera = 0;
        if ($jsonObject->has($gdProjectStrings->{FOLLOW_BASE_LAYER_CAMERA})) {
            $followBaseLayerCamera = $jsonObject->getBoolean($gdProjectStrings->{FOLLOW_BASE_LAYER_CAMERA});
        } else {
            $followBaseLayerCamera = 0;
        }
        $self->{followBaseLayerCamera} = $followBaseLayerCamera;
        my $ambientLightBasicColor = undef;
        if ($jsonObject->has($gdProjectStrings->{AMBIENT_LIGHT_COLOR_R})) {
            $ambientLightBasicColor = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->createInstanceARGB(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance()->{ALPHA}, $jsonObject->getInt($gdProjectStrings->{AMBIENT_LIGHT_COLOR_R}), $jsonObject->getInt($gdProjectStrings->{AMBIENT_LIGHT_COLOR_G}), $jsonObject->getInt($gdProjectStrings->{AMBIENT_LIGHT_COLOR_B}), $self->{name});
        } else {
            $ambientLightBasicColor = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK};
        }
        $self->{ambientLightBasicColor} = $ambientLightBasicColor;
        if ($jsonObject->has($gdProjectStrings->{CAMERAS})) {
            my $camerasJSONArray = $jsonObject->getJSONArray($gdProjectStrings->{CAMERAS});
            my $size = java::lang::Object::jstring_call($camerasJSONArray, 'length');
            my $nextJSONObject = undef;
            for (my $index = 0; $index < $size; $index++) {
                $nextJSONObject = $camerasJSONArray->getJSONObject($index);
                $self->{cameraList}->add('org::allbinary::gdevelop::json::GDLayer'->new($nextJSONObject));
            }
        }
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::JSONArray ();
# lazy: use org::json::JSONObject ();
# lazy: use org::allbinary::gdevelop::json::GDProjectStrings ();

1;

