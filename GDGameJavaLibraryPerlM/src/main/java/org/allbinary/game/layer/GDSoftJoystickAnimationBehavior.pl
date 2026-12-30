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

package org::allbinary::game::layer::GDSoftJoystickAnimationBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::layer::GDAnimationBehaviorBase';


sub _init_fields {
    my ($self) = @_;
    $self->{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance();
    $self->{initialX} = 0 unless exists $self->{initialX};
    $self->{initialY} = 0 unless exists $self->{initialY};
}

sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'initialX', 'initialY'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $gdObject, $animationInterfaceFactoryInterfaceArray) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::init');
        my $indexedAnimationArray = $self->SUPER::init($gdObject, $animationInterfaceFactoryInterfaceArray);
        my $simultaneousCompoundIndexedAnimation = $indexedAnimationArray->[0];
        my $animation = $simultaneousCompoundIndexedAnimation->getAnimationInterfaceArray()->[1];
        if (($java::lang::Object::jloaded{'org::allbinary::game::layout::GDConfig'} // java::lang::Object::jload('org::allbinary::game::layout::GDConfig'))->getInstance()->isFingerControls()) {
            $animation->setDx(do { use integer; $gdObject->{width} >> 2 });
            $animation->setDy(do { use integer; $gdObject->{height} >> 2 });
        }
        $self->{initialX} = $animation->getDx();
        $self->{initialY} = $animation->getDy();
        return $indexedAnimationArray;
}


# throws Exception
sub set {
    my ($self, $gameLayer, $gdObject) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::set');
        my $simultaneousCompoundIndexedAnimation = $gameLayer->getIndexedAnimationInterfaceArray()->[0];
        my $animation = $simultaneousCompoundIndexedAnimation->getAnimationInterfaceArray()->[1];
        my $softJoystickInterface = $gdObject;
        my $point = $softJoystickInterface->getPoint();
        if (java::lang::Object::jsame($point, ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO})
            ) {
            $animation->setDx($self->{initialX});
            $animation->setDy($self->{initialY});
        } else {
            $animation->setDx((((($point->getX() - $gameLayer->getXP() - (do { use integer; $gameLayer->getWidth() >> 2 })) & 4294967295) ^ 2147483648) - 2147483648));
            $animation->setDy((((($point->getY() - $gameLayer->getYP() - (do { use integer; $gameLayer->getHeight() >> 2 })) & 4294967295) ^ 2147483648) - 2147483648));
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::compound::SimultaneousCompoundIndexedAnimation ();
# lazy: use org::allbinary::game::layout::GDConfig ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
use org::allbinary::game::layer::GDAnimationBehaviorBase ();

1;

