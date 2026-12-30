# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::layer::GDPrimitiveDrawingLinesOnlyAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface','org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly'} // java::lang::Object::jload('org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly'))->new();
}


# throws Exception
sub getInstanceAnimation {
    my ($self, $animationInterface) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly'} // java::lang::Object::jload('org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly'))->new();
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly ();

1;

