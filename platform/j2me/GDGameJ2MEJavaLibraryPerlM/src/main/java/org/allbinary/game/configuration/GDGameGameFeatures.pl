#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

package org::allbinary::game::configuration::GDGameGameFeatures;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::init::InitInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{GRAPHICS_OPTIONS} = "Graphics Options";
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self) = @_;
        my $sensorFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeatureFactory'))->getInstance();
        my $gameFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance();
        my $gameConfigurationSingleton = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationSingleton'))->getInstance();
        my $gameConfigurationCentral = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance();
        $gameConfigurationSingleton->add($gameConfigurationCentral->{VIBRATION});
        $gameConfigurationSingleton->add($gameConfigurationCentral->{ORIENTATION});
        $gameConfigurationSingleton->add($gameConfigurationCentral->{SPEED});
        my $multipleList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $multipleList->add($gameFeatureFactory->{SOUND});
        $multipleList->add($gameFeatureFactory->{SCREEN_SHAKE});
        ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups'))->getMultipleInstance()->add($self->{GRAPHICS_OPTIONS}, $multipleList);
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureChoiceGroups ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::SensorFeatureFactory ();
use org::allbinary::init::InitInterface ();
# lazy: use org::allbinary::game::configuration::GameConfigurationSingleton ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();

1;

