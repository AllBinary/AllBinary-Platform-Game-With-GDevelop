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

package org::allbinary::input::motion::button::GDGameNeededTouchButtonsBuilder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::button::BaseTouchInput';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::input::motion::button::GDGameNeededTouchButtonsBuilder'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class, $sensorGameUpdateProcessor) = @_;
        return $org::allbinary::input::motion::button::GDGameNeededTouchButtonsBuilder::instance;
}


sub build {
    my ($self) = @_;
    return $self->SUPER::build(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::build');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "build");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::input::motion::button::BaseTouchInput ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::input::gyro::SensorGameUpdateProcessor ();

1;

