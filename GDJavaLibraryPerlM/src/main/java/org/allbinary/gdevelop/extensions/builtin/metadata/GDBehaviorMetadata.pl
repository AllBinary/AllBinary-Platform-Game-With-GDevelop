# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::metadata::GDBehaviorMetadata;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $RETURN_ = "Return ";
our $COMPARE_ = "Compare ";

sub _init_fields {
    my ($self) = @_;
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{parameterFactory} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory'))->getInstance();
    $self->{extensionNamespace} = undef unless exists $self->{extensionNamespace};
    $self->{aname} = undef unless exists $self->{aname};
    $self->{fullname} = undef unless exists $self->{fullname};
    $self->{defaultName} = undef unless exists $self->{defaultName};
    $self->{description} = undef unless exists $self->{description};
    $self->{group} = undef unless exists $self->{group};
    $self->{icon24x24} = undef unless exists $self->{icon24x24};
    $self->{className} = undef unless exists $self->{className};
    $self->{behavior} = undef unless exists $self->{behavior};
    $self->{behaviorsSharedData} = undef unless exists $self->{behaviorsSharedData};
    $self->{conditionInstructionMetadataList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{actionInstructionMetadataList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{nameToConditionInstructionMetadataMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
    $self->{nameToActionInstructionMetadataMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
    $self->{nameToExpressionMetadataMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
    $self->{nameToStrExpressionMetadataMap} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashMap'} // java::lang::Object::jload('org::allbinary::util::ABHashMap'))->new();
}


sub new {
    my ($class, $extensionNamespace, $name, $fullname, $defaultName, $description, $group, $icon24x24, $className, $behavior, $behaviorsSharedData) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{extensionNamespace} = $extensionNamespace;
        $self->{aname} = $name;
        $self->{fullname} = $fullname;
        $self->{defaultName} = $defaultName;
        $self->{description} = $description;
        $self->{group} = $group;
        $self->{icon24x24} = $icon24x24;
        $self->{className} = $className;
        $self->{behavior} = $behavior;
        $self->{behaviorsSharedData} = $behaviorsSharedData;
    return $self;
}


sub addCondition {
    my ($self, $name, $fullname, $description, $sentence, $group, $icon, $smallicon) = @_;
        my $nameWithNamespace = ((length($self->{extensionNamespace}) == 0) ? $name : ($self->{extensionNamespace} // 'null') . ($name // 'null'));
        my $instructionMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata'))->new($self->{extensionNamespace}, $nameWithNamespace, $fullname, $description, $sentence, $group, $icon, $smallicon);
        $self->{conditionInstructionMetadataList}->add($instructionMetadata);
        return $instructionMetadata;
}


sub addAction {
    my ($self, $name, $fullname, $description, $sentence, $group, $icon, $smallicon) = @_;
        my $nameWithNamespace = ((length($self->{extensionNamespace}) == 0) ? $name : ($self->{extensionNamespace} // 'null') . ($name // 'null'));
        my $instructionMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata'))->new($self->{extensionNamespace}, $nameWithNamespace, $fullname, $description, $sentence, $group, $icon, $smallicon);
        $self->{actionInstructionMetadataList}->add($instructionMetadata);
        return $instructionMetadata;
}


sub addScopedCondition {
    my ($self, $name, $fullname, $description, $sentence, $group, $icon, $smallicon) = @_;
        my $nameWithNamespace = java::lang::Object::jstring('java::lang::StringBuilder'->new()->append($self->getName())->append(($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::GDPlatformExtension'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::GDPlatformExtension'))->getInstance()->{NAMESPACE_SEP})->append($name));
        my $instructionMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata'))->new($self->{extensionNamespace}, $nameWithNamespace, $fullname, $description, $sentence, $group, $icon, $smallicon);
        $self->{nameToConditionInstructionMetadataMap}->put($nameWithNamespace, $instructionMetadata);
        return $instructionMetadata;
}


sub addScopedAction {
    my ($self, $name, $fullname, $description, $sentence, $group, $icon, $smallicon) = @_;
        my $nameWithNamespace = java::lang::Object::jstring('java::lang::StringBuilder'->new()->append($self->getName())->append(($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::GDPlatformExtension'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::GDPlatformExtension'))->getInstance()->{NAMESPACE_SEP})->append($name));
        my $instructionMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata'))->new($self->{extensionNamespace}, $nameWithNamespace, $fullname, $description, $sentence, $group, $icon, $smallicon);
        $self->{nameToActionInstructionMetadataMap}->put($nameWithNamespace, $instructionMetadata);
        return $instructionMetadata;
}


sub addExpression {
    my ($self, $name, $fullname, $description, $group, $smallicon) = @_;
        my $expressionMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDExpressionMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDExpressionMetadata'))->new($self->{parameterFactory}->{NUMBER}, $self->{extensionNamespace}, $name, $fullname, $description, $group, $smallicon);
        $self->{nameToExpressionMetadataMap}->put($name, $expressionMetadata);
        return $expressionMetadata;
}


sub addStrExpression {
    my ($self, $name, $fullname, $description, $group, $smallicon) = @_;
        my $expressionMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDExpressionMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDExpressionMetadata'))->new($self->{parameterFactory}->{STRING}, $self->{extensionNamespace}, $name, $fullname, $description, $group, $smallicon);
        $self->{nameToStrExpressionMetadataMap}->put($name, $expressionMetadata);
        return $expressionMetadata;
}


sub addExpressionAndConditionAndAction {
    my ($self, $type, $name, $fullname, $descriptionSubject, $sentenceName, $group, $icon) = @_;
        my $expression = ((($type // "\x{110000}") eq ($self->{parameterFactory}->{NUMBER} // "\x{110000}")) ? $self->addExpression($name, $fullname, java::lang::Object::jstring('java::lang::StringBuilder'->new()->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDBehaviorMetadata::RETURN_)->append($descriptionSubject)->append($self->{commonSeps}->{PERIOD})), $group, $icon) : $self->addStrExpression($name, $fullname, java::lang::Object::jstring('java::lang::StringBuilder'->new()->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDBehaviorMetadata::RETURN_)->append($descriptionSubject)->append($self->{commonSeps}->{PERIOD})), $group, $icon));
        my $conditionInstructionMetadata = $self->addScopedCondition($name, $fullname, java::lang::Object::jstring('java::lang::StringBuilder'->new()->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDBehaviorMetadata::COMPARE_)->append($descriptionSubject)->append($self->{commonSeps}->{PERIOD})), $sentenceName, $group, $icon, $icon);
        my $actionInstructionMetadata = $self->addScopedAction("Set" . ($name // 'null'), $fullname, java::lang::Object::jstring('java::lang::StringBuilder'->new()->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDBehaviorMetadata::COMPARE_)->append($descriptionSubject)->append($self->{commonSeps}->{PERIOD})), $sentenceName, $group, $icon, $icon);
        return ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDMultipleInstructionMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDMultipleInstructionMetadata'))->new($expression, $conditionInstructionMetadata, $actionInstructionMetadata);
}


sub getName {
    my ($self) = @_;
        return $self->{behavior}->{type};
}

use java::lang::Object ();
use java::lang::StringBuilder ();
# lazy: use org::allbinary::gdevelop::extensions::GDPlatformExtension ();
# lazy: use org::allbinary::gdevelop::project::GDProjectBehavior ();
# lazy: use org::allbinary::gdevelop::project::GDProjectBehaviorsSharedData ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::ABHashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::metadata::GDExpressionMetadata ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::metadata::GDMultipleInstructionMetadata ();

1;

