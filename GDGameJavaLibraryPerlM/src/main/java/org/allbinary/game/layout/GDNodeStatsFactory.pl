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

package org::allbinary::game::layout::GDNodeStatsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layout::BaseGDNodeStats';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layout::BaseGDNodeStats'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{callCountGDNodeStats} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::CallCountGDNodeStats'} // java::lang::Object::jload('org::allbinary::game::layout::CallCountGDNodeStats'))->new();
    $self->{callStackGDNodeStats} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::CallStackGDNodeStats'} // java::lang::Object::jload('org::allbinary::game::layout::CallStackGDNodeStats'))->new();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layout::GDNodeStatsFactory::instance;
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->{callCountGDNodeStats}->reset();
        $self->{callStackGDNodeStats}->reset();
}


sub push {
    my ($self, $index, $name) = @_;
    return $self->SUPER::push(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::push');
        $self->{callCountGDNodeStats}->push($index, $name);
        $self->{callStackGDNodeStats}->push($index, $name);
}


sub log {
    my ($self, $stringBuilder, $anyType) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::string::StringMaker'))) && __PACKAGE__->can('SUPER::log');
        $self->{callCountGDNodeStats}->log($stringBuilder);
        $self->{callStackGDNodeStats}->log($stringBuilder, $anyType);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::game::layout::BaseGDNodeStats ();
# lazy: use org::allbinary::game::layout::CallCountGDNodeStats ();
# lazy: use org::allbinary::game::layout::CallStackGDNodeStats ();

1;

