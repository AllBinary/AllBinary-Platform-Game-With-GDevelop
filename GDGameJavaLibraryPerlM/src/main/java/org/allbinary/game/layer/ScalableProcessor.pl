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

package org::allbinary::game::layer::ScalableProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::ScalableBaseProcessor';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::ScalableProcessor'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::ScalableProcessor::instance;
}


sub process {
    my ($self, $gameLayer, $initIndexedAnimationInterface) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::animation::IndexedAnimation'))) && __PACKAGE__->can('SUPER::process');
        my $gdObject = $gameLayer->{gdObject};
        $initIndexedAnimationInterface->setScale($gdObject->{scaleX}, $gdObject->{scaleY});
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::game::layout::GDObject ();
use org::allbinary::game::layer::ScalableBaseProcessor ();

1;

