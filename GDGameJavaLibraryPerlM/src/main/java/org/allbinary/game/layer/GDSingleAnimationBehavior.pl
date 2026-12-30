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

package org::allbinary::game::layer::GDSingleAnimationBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::GDAnimationBehaviorBase';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDSingleAnimationBehavior'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{elapsedTime} = 0;
}

sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'elapsedTime'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::GDSingleAnimationBehavior::instance;
}


sub animate {
    my ($self, $gdObject, $initIndexedAnimationInterfaceArray, $timeDelta) = @_;
    return $self->SUPER::animate(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layout::GDObject'))) && __PACKAGE__->can('SUPER::animate');
        try {
            $self->{elapsedTime} = do { use integer; $self->{elapsedTime} + ($timeDelta) };
            if ($self->{elapsedTime} > 200) {
                $self->{elapsedTime} = do { use integer; $self->{elapsedTime} - 200 };
                $initIndexedAnimationInterfaceArray->[$gdObject->{animation}]->nextFrame();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "animate", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::game::layer::GDAnimationBehaviorBase ();

1;

