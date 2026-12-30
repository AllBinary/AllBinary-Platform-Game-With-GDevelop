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

package org::allbinary::game::combat::destroy::GDDestroyableSimpleBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::combat::destroy::DestroyableSimpleBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class, $ownerLayer) = @_;
    my $self = $class->SUPER::new($ownerLayer);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub setDestroyed {
    my ($self, $destroyed) = @_;
    return $self->SUPER::setDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDestroyed');
        $self->SUPER::setDestroyed($destroyed);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::game::combat::destroy::DestroyableSimpleBehavior ();

1;

