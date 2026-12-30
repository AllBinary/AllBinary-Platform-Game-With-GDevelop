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

package org::allbinary::game::layout::GDObjectStrings;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layout::GDObjectStrings'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{GDOBJECT} = "GDObject";
    $self->{NAME} = "name";
    $self->{GD_GAME_LAYER_WAS_NULL} = "GDGameLayer was null";
    $self->{CALLING_GDNODE} = " calling GDNode: ";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layout::GDObjectStrings::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

