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

package org::allbinary::game::layout::GDNodeUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layout::GDNodeUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NULL_GDNODE} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNode'} // java::lang::Object::jload('org::allbinary::game::layout::GDNode'))->new((-2147483648));
    $self->{gdNodesList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layout::GDNodeUtil::instance;
}


sub getOrCreateInstance {
    my ($self, $index) = @_;
        while ($index > (((($self->{gdNodesList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{gdNodesList}->add(($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodes'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodes'))->new());
        }
        return $self->{gdNodesList}->get($index);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::layout::GDNode ();
# lazy: use org::allbinary::game::layout::GDNodes ();

1;

