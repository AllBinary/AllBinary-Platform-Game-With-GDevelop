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

package org::allbinary::animation::compound::ScrollBarAnimationInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::compound::CompoundAnimationInterfaceFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{scaleProperties} = ($org::allbinary::media::ScaleProperties::instance // java::lang::Object::jstatic('org::allbinary::media::ScaleProperties', 'instance'));
}


sub new {
    my ($class, $basicAnimationInterfaceFactoryInterfaceArray, $width, $height, $animationBehaviorFactory) = @_;
    @{$java::lang::Object::jpre{$class}}{'width', 'height'} = (0, 0); my $self = $class->SUPER::new($basicAnimationInterfaceFactoryInterfaceArray, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{width} = $width;
        $self->{height} = $height;
    return $self;
}


sub createArray {
    my ($self, $size) = @_;
    return $self->SUPER::createArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createArray');
        return [(undef) x ($size)];
}


sub createAnimation {
    my ($self, $animationInterfaceArray) = @_;
    return $self->SUPER::createAnimation(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createAnimation');
        return ($java::lang::Object::jloaded{'org::allbinary::animation::compound::ScrollBarAnimation'} // java::lang::Object::jload('org::allbinary::animation::compound::ScrollBarAnimation'))->new($animationInterfaceArray, $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight}, $self->{animationBehaviorFactory}->getOrCreateInstance());
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
    return $self->SUPER::setInitialScale(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::ScaleProperties'))) && __PACKAGE__->can('SUPER::setInitialScale');
        $self->{scaleProperties} = $scaleProperties;
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
use org::allbinary::media::ScaleProperties ();
use org::allbinary::animation::compound::CompoundAnimationInterfaceFactory ();
# lazy: use org::allbinary::animation::compound::ScrollBarAnimation ();

1;

