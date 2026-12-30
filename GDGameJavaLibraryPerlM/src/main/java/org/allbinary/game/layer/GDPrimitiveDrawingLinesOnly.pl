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

package org::allbinary::game::layer::GDPrimitiveDrawingLinesOnly;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::Animation';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{pointFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
    $self->{NULL_ALLBINARY_LAYER} = ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER'));
    $self->{colorAnimation} = 'org::allbinary::animation::Animation'->new();
    $self->{linePathAnimation} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::LinePathAnimation'} // java::lang::Object::jload('org::allbinary::game::layer::LinePathAnimation'))->new();
    $self->{pointList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->{pointList}->clear();
}


sub addFillColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::addFillColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::addFillColor');
        $self->{colorAnimation}->setBasicColorP($basicColor);
}


sub addLineV2 {
    my ($self, $x, $y, $x2, $y2, $thickness) = @_;
    return $self->SUPER::addLineV2(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::addLineV2');
        $self->{pointList}->add($self->{pointFactory}->createXY($x, $y));
        $self->{pointList}->add($self->{pointFactory}->createXY($x2, $y2));
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{colorAnimation}->paintXY($graphics, $x, $y);
        my $size = $self->{pointList}->size();
        my $point = undef;
        my $nextPoint = undef;
        for (my $index = 1; $index < $size; $index = (((($index + (2)) & 4294967295) ^ 2147483648) - 2147483648)) {
            $point = $self->{pointList}->get((((($index - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $nextPoint = $self->{pointList}->get($index);
            $self->{linePathAnimation}->paint($graphics, $point, $nextPoint, $self->{NULL_ALLBINARY_LAYER});
        }
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::layer::LinePathAnimation ();

1;

