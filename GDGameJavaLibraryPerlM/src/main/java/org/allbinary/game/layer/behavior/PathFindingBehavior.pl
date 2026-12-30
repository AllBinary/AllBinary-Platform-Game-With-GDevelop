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

package org::allbinary::game::layer::behavior::PathFindingBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::behavior::GDBehavior';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::behavior::PathFindingBehavior'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::behavior::PathFindingBehavior::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub process {
    my ($self, $gameLayerList, $index, $graphics) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::process');
        my $gameLayer = $gameLayerList->get($index);
        my $gdObject = $gameLayer->{gdObject};
        if (!defined($gdObject)) {
            return 0;
        }
        return 0;
}


# throws Exception
sub setTarget {
    my ($self, $sourceGameLayer, $targetGameLayer, $x, $y) = @_;
    return $self->SUPER::setTarget(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDGameLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::setTarget');
        $targetGameLayer->setAllBinaryGameLayerManager($sourceGameLayer->{allBinaryGameLayerManagerP});
        my $pathFindingLayerInterface = ($sourceGameLayer);
        $pathFindingLayerInterface->setTarget($targetGameLayer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::layer::behavior::GDBehavior ();

1;

