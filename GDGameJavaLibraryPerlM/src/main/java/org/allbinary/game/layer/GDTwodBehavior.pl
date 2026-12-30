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

package org::allbinary::game::layer::GDTwodBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{animationBehavior} = undef unless exists $self->{animationBehavior};
    $self->{rotationRemainder} = 0.0 unless exists $self->{rotationRemainder};
}


sub new {
    my ($class, $animationBehavior) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{animationBehavior} = $animationBehavior;
    return $self;
}


sub process {
    my ($self, $gdObject, $rotationAnimation) = @_;
}


# throws Exception
sub reset {
    my ($self, $gameLayer, $gdObject) = @_;
        $self->{rotationRemainder} = 0.0;
        $self->{animationBehavior}->set($gameLayer, $gdObject);
}


sub updateRotation {
    my ($self, $gameLayer, $timeDelta) = @_;
        my $gdObject = $gameLayer->{gdObject};
        my $newPortion = (do { my $jl = $gdObject->{rotationP} * $timeDelta; my $jr = 1000; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        $self->{rotationRemainder} = $self->{rotationRemainder} + $newPortion;
        my $angleAdjustment = ((int(java::lang::Object::jd2i($self->{rotationRemainder})) + 32768) % 65536 - 32768);
        if ($angleAdjustment != 0) {
            my $adjustedAngle2 = (((($gdObject->{angleP} + $angleAdjustment) & 4294967295) ^ 2147483648) - 2147483648);
            while ($adjustedAngle2 > 359) {
                $adjustedAngle2 = (((($adjustedAngle2 - (360)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            while ($adjustedAngle2 < 0) {
                $adjustedAngle2 = (((($adjustedAngle2 + (360)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $gdObject->setAngle(((int($adjustedAngle2) + 32768) % 65536 - 32768));
            $gdObject->{angleP} = ((int($adjustedAngle2) + 32768) % 65536 - 32768);
            $self->getAnimationBehavior()->setRotation($gameLayer, $angleAdjustment);
            $self->{rotationRemainder} -= $angleAdjustment;
        } else {
        }
}


sub getAnimationBehavior {
    my ($self) = @_;
        return $self->{animationBehavior};
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::RotationAnimation ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

