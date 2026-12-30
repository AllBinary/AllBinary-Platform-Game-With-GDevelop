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

package org::allbinary::game::layer::GDAnimationBehaviorBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDAnimationBehaviorBase'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::GDAnimationBehaviorBase::instance;
}


sub init {
    my ($self, $gdObject, $animationInterfaceFactoryInterfaceArray) = @_;
        my $size = scalar(@{$animationInterfaceFactoryInterfaceArray});
        my $initIndexedAnimationInterfaceArray = [(undef) x ($size)];
        for (my $index = 0; $index < $size; $index++) {
            try {
                $initIndexedAnimationInterfaceArray->[$index] = $animationInterfaceFactoryInterfaceArray->[$index]->getInstance(java::lang::Object::jhash($gdObject));
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(java::lang::Object::jstring($animationInterfaceFactoryInterfaceArray->[$index]))->append(" index: ")->appendint($index)), $self, $commonStrings->{CONSTRUCTOR}, $e);
                $self->{logUtil}->put(java::lang::Object::jstring($gdObject), $self, $commonStrings->{CONSTRUCTOR}, $e);
                } else { die $jexception; }
        }
        }
        return $initIndexedAnimationInterfaceArray;
}


sub setAnimationArray {
    my ($self, $rotationAnimationInterfaceArray) = @_;
}


sub hasFocus {
    my ($self) = @_;
        return 0;
}


sub setFocus {
    my ($self, $focused) = @_;
}


sub add {
    my ($self, $gameLayer) = @_;
}


# throws Exception
sub set {
    my ($self, $gameLayer, $gdObject) = @_;
}


sub setRotation {
    my ($self, $gameLayer, $angleAdjustment) = @_;
}


sub animate {
    my ($self, $gdObject, $initIndexedAnimationInterfaceArray, $timeDelta) = @_;
}


sub toString {
    my ($self, $gdObject, $stringBuffer) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();

1;

