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

package org::allbinary::game::layer::GDThreedBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::GDTwodBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{rotationAnimationInterfaceArray} = undef unless exists $self->{rotationAnimationInterfaceArray};
    $self->{rotationRemainderZ} = 0.0 unless exists $self->{rotationRemainderZ};
}


sub new {
    my ($class, $animationBehavior, $rotationAnimationInterfaceArray) = @_;
    @{$java::lang::Object::jpre{$class}}{'rotationRemainderZ'} = (0.0); my $self = $class->SUPER::new($animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{rotationAnimationInterfaceArray} = $rotationAnimationInterfaceArray;
    return $self;
}


# throws Exception
sub reset {
    my ($self, $gameLayer, $gdObject) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::reset');
        $self->SUPER::reset($gameLayer, $gdObject);
        $self->{rotationRemainderZ} = 0.0;
}


sub updateRotation {
    my ($self, $gameLayer, $timeDelta) = @_;
    return $self->SUPER::updateRotation(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::updateRotation');
        $self->SUPER::updateRotation($gameLayer, $timeDelta);
        my $gdObject = $gameLayer->{gdObject};
        my $newPortion = (do { my $jl = $gdObject->{rotationZP} * $timeDelta; my $jr = 1000; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        $self->{rotationRemainderZ} = $self->{rotationRemainderZ} + $newPortion;
        my $angleAdjustment = ((int(java::lang::Object::jd2i($self->{rotationRemainderZ})) + 32768) % 65536 - 32768);
        if ($angleAdjustment != 0) {
            $gdObject->{angleP} = ((int(((((($gdObject->{angleP} + $angleAdjustment) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768);
            $self->setRotationZ($gdObject, $angleAdjustment);
            $self->{rotationRemainderZ} -= $angleAdjustment;
        } else {
        }
}


sub setRotationZ {
    my ($self, $gdObject, $angleAdjustment) = @_;
    return $self->SUPER::setRotationZ(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::setRotationZ');
        my $rotationAnimation = $self->{rotationAnimationInterfaceArray}->[$gdObject->{animation}];
        if ($angleAdjustment > 0) {
            my $value = $angleAdjustment;
            while ($value > 0) {
                $rotationAnimation->nextRotationZ();
                $value = (($value - 1 + 32768) % 65536 - 32768);
            }
        } else {
            my $value = $angleAdjustment;
            while ($value < 0) {
                $rotationAnimation->previousRotationZ();
                $value = (($value + 1 + 32768) % 65536 - 32768);
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::RotationAnimation ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::game::layer::GDTwodBehavior ();

1;

