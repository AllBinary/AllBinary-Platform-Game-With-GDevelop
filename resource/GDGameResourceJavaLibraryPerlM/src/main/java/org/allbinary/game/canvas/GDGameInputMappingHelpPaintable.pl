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

package org::allbinary::game::canvas::GDGameInputMappingHelpPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::paint::help::InputMappingHelpPaintable','org::allbinary::animation::AnimationInterface';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDGameInputMappingHelpPaintable'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GDGameInputMappingHelpPaintable::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::game::gd::input::GDGameGameInputMappingFactory'} // java::lang::Object::jload('org::allbinary::game::gd::input::GDGameGameInputMappingFactory'))->getInstance()->get(), ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{YELLOW});
        # super(...) made $self above
    return $self;
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
}


# throws Exception
sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::gd::input::GDGameGameInputMappingFactory ();
use org::allbinary::animation::AnimationInterface ();
# lazy: use org::allbinary::game::paint::help::HelpPaintable ();
use org::allbinary::game::paint::help::InputMappingHelpPaintable ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();

1;

