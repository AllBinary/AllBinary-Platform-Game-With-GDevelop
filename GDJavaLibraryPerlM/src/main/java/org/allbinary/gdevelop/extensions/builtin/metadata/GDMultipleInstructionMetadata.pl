# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::metadata::GDMultipleInstructionMetadata;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{expression} = undef unless exists $self->{expression};
    $self->{conditionInstructionMetadata} = undef unless exists $self->{conditionInstructionMetadata};
    $self->{actionInstructionMetadata} = undef unless exists $self->{actionInstructionMetadata};
}


sub new {
    my ($class, $expression, $conditionInstructionMetadata, $actionInstructionMetadata) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{expression} = $expression;
        $self->{conditionInstructionMetadata} = $conditionInstructionMetadata;
        $self->{actionInstructionMetadata} = $actionInstructionMetadata;
    return $self;
}


sub addParameter {
    my ($self, $type, $label, $optionalObjectType, $parameterIsOptional) = @_;
        $self->{expression}->addParameter($type, $label, $optionalObjectType, $parameterIsOptional);
        $self->{conditionInstructionMetadata}->addParameter($type, $label, $optionalObjectType, $parameterIsOptional);
        $self->{actionInstructionMetadata}->addParameter($type, $label, $optionalObjectType, $parameterIsOptional);
        return $self;
}


sub useStandardParameters {
    my ($self, $type) = @_;
        $self->{conditionInstructionMetadata}->useStandardRelationalOperatorParameters($type);
        $self->{actionInstructionMetadata}->useStandardOperatorParameters($type);
        return $self;
}

use java::lang::Object ();

1;

