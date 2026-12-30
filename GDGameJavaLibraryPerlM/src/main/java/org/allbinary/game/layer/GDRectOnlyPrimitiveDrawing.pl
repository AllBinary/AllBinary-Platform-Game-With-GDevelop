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

package org::allbinary::game::layer::GDRectOnlyPrimitiveDrawing;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::Animation';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{rectangleFilledAnimation} = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::ARectangleFilledAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::ARectangleFilledAnimation'))->new();
    $self->{x} = 0 unless exists $self->{x};
    $self->{y} = 0 unless exists $self->{y};
}

sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'x', 'y'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
}


sub addFillColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::addFillColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::addFillColor');
        $self->{rectangleFilledAnimation}->setBasicColorP($basicColor);
}


sub addFillRectangle {
    my ($self, $x, $y, $x2, $y2) = @_;
    return $self->SUPER::addFillRectangle(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::addFillRectangle');
        $self->{rectangleFilledAnimation}->{x} = $x;
        $self->{rectangleFilledAnimation}->{y} = $y;
        $self->{rectangleFilledAnimation}->setWidth((((($x2 - $x) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{rectangleFilledAnimation}->setHeight((((($y2 - $y) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{rectangleFilledAnimation}->paintXY($graphics, $self->{x}, $self->{y});
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::vector::ARectangleFilledAnimation ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();

1;

