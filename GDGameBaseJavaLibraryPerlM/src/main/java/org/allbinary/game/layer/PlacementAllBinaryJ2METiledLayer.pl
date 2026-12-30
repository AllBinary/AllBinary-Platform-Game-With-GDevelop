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

package org::allbinary::game::layer::PlacementAllBinaryJ2METiledLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::AllBinaryJ2METiledLayer';


sub _init_fields {
    my ($self) = @_;
    $self->{colorArray} = [int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED} // java::lang::Object::jnpe()), int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREEN} // java::lang::Object::jnpe()), int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{YELLOW} // java::lang::Object::jnpe()), int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLUE} // java::lang::Object::jnpe())];
}


sub new {
    my ($class, $dataId, $tiledLayer, $i_Map2DArray, $debugColor) = @_;
    my $self = $class->SUPER::new($dataId, $tiledLayer, $i_Map2DArray, $debugColor);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub setPosition {
    my ($self, $x, $y, $z) = @_;
    return $self->SUPER::setPosition(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setPosition');
        $self->SUPER::setPosition($x, $y, $z);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
}


sub paintPlacementDebug {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintPlacementDebug(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintPlacementDebug');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::game::TiledLayer ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::game::layer::AllBinaryJ2METiledLayer ();

1;

