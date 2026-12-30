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

package org::allbinary::input::motion::button::GDGameNeededTouchButtonsBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class, $sensorGameUpdateProcessor) = @_;
        if ($sensorGameUpdateProcessor->isAnySensor()) {
            return ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::GDGameNeededWithSensorTouchButtonsBuilder'} // java::lang::Object::jload('org::allbinary::input::motion::button::GDGameNeededWithSensorTouchButtonsBuilder'))->new();
        } elsif (($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenFactory'))->getInstance()->isMultiTouch()) {
            return ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::GDGameNeededMultiTouchButtonsBuilder'} // java::lang::Object::jload('org::allbinary::input::motion::button::GDGameNeededMultiTouchButtonsBuilder'))->new();
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::GDGameNeededMultiTouchButtonsBuilder'} // java::lang::Object::jload('org::allbinary::input::motion::button::GDGameNeededMultiTouchButtonsBuilder'))->new();
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::input::gyro::SensorGameUpdateProcessor ();
# lazy: use org::allbinary::input::motion::button::TouchScreenFactory ();
# lazy: use org::allbinary::input::motion::button::GDGameNeededMultiTouchButtonsBuilder ();
# lazy: use org::allbinary::input::motion::button::GDGameNeededWithSensorTouchButtonsBuilder ();

1;

