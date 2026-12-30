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

package org::allbinary::game::layout::OffsetBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layout::BaseOffsetBehavior';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layout::OffsetBehavior'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layout::OffsetBehavior::instance;
}


sub PointX {
    my ($self, $value) = @_;
    return $self->SUPER::PointX(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::PointX');
        return $value;
}


sub PointY {
    my ($self, $value) = @_;
    return $self->SUPER::PointY(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::PointY');
        return $value;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::layout::BaseOffsetBehavior ();

1;

