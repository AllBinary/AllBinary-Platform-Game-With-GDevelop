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

package org::allbinary::logic::system::security::licensing::GDGameClientInformationInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::system::security::licensing::ClientInformationFactory';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::security::licensing::GDGameClientInformationInterfaceFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getFactoryInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::security::licensing::GDGameClientInformationInterfaceFactory::instance;
}


sub getInstance {
    my ($self) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInstance');
        return ($org::allbinary::logic::system::security::licensing::GDGamePCClientInformation::instance // java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::GDGamePCClientInformation', 'instance'));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::logic::system::security::licensing::ClientInformationFactory ();
use org::allbinary::logic::system::security::licensing::GDGamePCClientInformation ();

1;

