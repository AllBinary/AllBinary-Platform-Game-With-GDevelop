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

package org::allbinary::game::input::GDRGameInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::GameInputProcessor';


sub _init_fields {
    my ($self) = @_;
    $self->{releasedGameInputProcessor} = 'org::allbinary::game::input::GameInputProcessor'->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub processReleasedEvent {
    my ($self, $allbinaryLayerManager, $gameKeyEvent) = @_;
    return $self->SUPER::processReleasedEvent(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::processReleasedEvent');
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::game::input::GameInputProcessor ();

1;

