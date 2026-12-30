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

package org::allbinary::game::gd::input::GDGameGameInputMappingFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::gd::input::GDGameGameInputMappingFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{gameInputMappingArray} = [(undef) x (7)];
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::gd::input::GDGameGameInputMappingFactory::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gameKeyFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance();
        do { my $ja = $self->{gameInputMappingArray}; my $ji = 0; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::GameInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::GameInputMapping'))->new("Fire", $gameKeyFactory->{KEY_NUM1}) };
        do { my $ja = $self->{gameInputMappingArray}; my $ji = 1; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::GameInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::GameInputMapping'))->new("Up", $gameKeyFactory->{UP}) };
        do { my $ja = $self->{gameInputMappingArray}; my $ji = 2; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::GameInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::GameInputMapping'))->new("Left", $gameKeyFactory->{LEFT}) };
        do { my $ja = $self->{gameInputMappingArray}; my $ji = 3; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::GameInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::GameInputMapping'))->new("Right", $gameKeyFactory->{RIGHT}) };
        do { my $ja = $self->{gameInputMappingArray}; my $ji = 4; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::GameInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::GameInputMapping'))->new("Down", $gameKeyFactory->{DOWN}) };
        do { my $ja = $self->{gameInputMappingArray}; my $ji = 5; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::GameInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::GameInputMapping'))->new("Zoom Out", $gameKeyFactory->{KEY_NUM3}) };
        do { my $ja = $self->{gameInputMappingArray}; my $ji = 6; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::GameInputMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::GameInputMapping'))->new("Zoom In", $gameKeyFactory->{KEY_NUM0}) };
    return $self;
}


sub get {
    my ($self) = @_;
        return $self->{gameInputMappingArray};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
# lazy: use org::allbinary::game::input::mapping::GameInputMapping ();

1;

