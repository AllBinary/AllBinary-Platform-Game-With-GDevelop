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

package org::allbinary::game::layer::GDRotationBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::GDAnimationBehaviorBase';


sub _init_fields {
    my ($self) = @_;
    $self->{frameUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::FrameUtil'} // java::lang::Object::jload('org::allbinary::math::FrameUtil'))->getInstance();
    $self->{rotationAnimationInterfaceArrayP} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullRotationAnimationFactory'))->getFactoryInstance()->{NULL_ROTATION_ANIMATION_ARRAY};
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $gdObject, $animationInterfaceFactoryInterfaceArray) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::init');
        my $size = scalar(@{$animationInterfaceFactoryInterfaceArray});
        my $initIndexedAnimationInterfaceArray = [(undef) x ($size)];
        for (my $index = 0; $index < $size; $index++) {
            try {
                $initIndexedAnimationInterfaceArray->[$index] = $animationInterfaceFactoryInterfaceArray->[$index]->getInstance(0);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(java::lang::Object::jstring($animationInterfaceFactoryInterfaceArray->[$index]))->append(" index: ")->appendint($index)), $self, $commonStrings->{CONSTRUCTOR}, $e);
                $self->{logUtil}->put(java::lang::Object::jstring($gdObject), $self, $commonStrings->{CONSTRUCTOR}, $e);
                } else { die $jexception; }
        }
        }
        $self->{rotationAnimationInterfaceArrayP} = $initIndexedAnimationInterfaceArray;
        return $initIndexedAnimationInterfaceArray;
}


sub setAnimationArray {
    my ($self, $rotationAnimationInterfaceArray) = @_;
    return $self->SUPER::setAnimationArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAnimationArray');
        $self->{rotationAnimationInterfaceArrayP} = $rotationAnimationInterfaceArray;
}


sub getRotationAnimationInterfaceArray {
    my ($self) = @_;
    return $self->SUPER::getRotationAnimationInterfaceArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRotationAnimationInterfaceArray');
        return $self->{rotationAnimationInterfaceArrayP};
}


# throws Exception
sub set {
    my ($self, $gameLayer, $gdObject) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::set');
        my $size = scalar(@{$self->{rotationAnimationInterfaceArrayP}});
        for (my $index = 0; $index < $size; $index++) {
            $self->{rotationAnimationInterfaceArrayP}->[$index]->setFrame($self->{frameUtil}->getFrameForAngle(((int(0) + 32768) % 65536 - 32768), 1));
        }
}


sub setRotation {
    my ($self, $gameLayer, $angleAdjustment) = @_;
    return $self->SUPER::setRotation(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setRotation');
        my $gdObject = $gameLayer->{gdObject};
        my $rotationAnimation = undef;
        $rotationAnimation = $self->{rotationAnimationInterfaceArrayP}->[$gdObject->{animation}];
        if ($angleAdjustment > 0) {
            my $value = $angleAdjustment;
            while ($value > 0) {
                $rotationAnimation->nextRotation();
                $value = (($value - 1 + 32768) % 65536 - 32768);
            }
        } else {
            my $value = $angleAdjustment;
            while ($value < 0) {
                $rotationAnimation->previousRotation();
                $value = (($value + 1 + 32768) % 65536 - 32768);
            }
        }
}


sub toString {
    my ($self, $gdObject, $stringBuffer) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::logic::string::StringMaker'))) && __PACKAGE__->can('SUPER::toString');
        my $rotationAnimation = $self->{rotationAnimationInterfaceArrayP}->[$gdObject->{animation}];
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::graphics::GraphicsStrings'} // java::lang::Object::jload('org::allbinary::graphics::GraphicsStrings'))->getInstance()->{ANGLE})->appendint($rotationAnimation->getAngleInfoP()->getAngle());
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::NullRotationAnimationFactory ();
# lazy: use org::allbinary::animation::RotationAnimation ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::graphics::GraphicsStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::math::FrameUtil ();
use org::allbinary::game::layer::GDAnimationBehaviorBase ();

1;

