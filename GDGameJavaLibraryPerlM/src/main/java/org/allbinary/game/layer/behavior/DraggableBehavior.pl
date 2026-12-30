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

package org::allbinary::game::layer::behavior::DraggableBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::behavior::GDBehavior';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::behavior::DraggableBehavior'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::behavior::DraggableBehavior::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub process {
    my ($self, $gameLayerList, $index, $graphics) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::process');
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::layer::behavior::GDBehavior ();

1;

