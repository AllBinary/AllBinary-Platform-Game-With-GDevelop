# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $_PARAM = "_PARAM";
our $_OF_PARAM0_ = " of _PARAM0_ ";

sub _init_fields {
    my ($self) = @_;
    $self->{parameterFactory} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{fullname} = undef unless exists $self->{fullname};
    $self->{description} = undef unless exists $self->{description};
    $self->{sentence} = undef unless exists $self->{sentence};
    $self->{group} = undef unless exists $self->{group};
    $self->{icon} = undef unless exists $self->{icon};
    $self->{smallIcon} = undef unless exists $self->{smallIcon};
    $self->{extensionNamespace} = undef unless exists $self->{extensionNamespace};
    $self->{helpPath} = undef unless exists $self->{helpPath};
    $self->{canHaveSubInstructions} = 0 unless exists $self->{canHaveSubInstructions};
    $self->{isPrivate} = 0 unless exists $self->{isPrivate};
    $self->{objectInstruction} = 0 unless exists $self->{objectInstruction};
    $self->{behaviorInstruction} = 0 unless exists $self->{behaviorInstruction};
    $self->{codeExtraInformation} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDExtraInformation'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDExtraInformation'))->new();
    $self->{parameterList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{hidden} = 0 unless exists $self->{hidden};
    $self->{usageComplexity} = 5;
}


sub new {
    my ($class, $extensionNamespace, $name, $fullname, $description, $sentence, $group, $icon, $smallIcon) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{extensionNamespace} = $extensionNamespace;
        $self->{name} = $name;
        $self->{fullname} = $fullname;
        $self->{description} = $description;
        $self->{sentence} = $sentence;
        $self->{group} = $group;
        $self->{icon} = $icon;
        $self->{smallIcon} = $smallIcon;
        $self->{helpPath} = $self->{stringUtil}->{EMPTY_STRING};
        $self->{canHaveSubInstructions} = 0;
        $self->{hidden} = 0;
        $self->{isPrivate} = 0;
        $self->{objectInstruction} = 0;
        $self->{behaviorInstruction} = 0;
    return $self;
}


sub addParameter {
    my ($self, $type, $description, $optionalObjectType, $parameterIsOptional) = @_;
        my $supplementaryInformation = (($self->{parameterFactory}->isObject($type) || $self->{parameterFactory}->isBehavior($type)) ? (((length($optionalObjectType) == 0) ? $self->{stringUtil}->{EMPTY_STRING} : ($self->{extensionNamespace} // 'null') . ($optionalObjectType // 'null'))) : $optionalObjectType);
        my $parameterMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata'))->new($type, $supplementaryInformation, $parameterIsOptional, $description, 0);
        $self->{parameterList}->add($parameterMetadata);
        return $self;
}


sub addCodeOnlyParameter {
    my ($self, $type, $supplementaryInformation) = @_;
        my $parameterMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata'))->new($type, $supplementaryInformation, 0, $self->{stringUtil}->{EMPTY_STRING}, 0);
        $self->{parameterList}->add($parameterMetadata);
        return $self;
}


sub useStandardRelationalOperatorParameters {
    my ($self, $type) = @_;
        $self->{codeExtraInformation}->setManipulatedType($type);
        $self->addParameter($self->{parameterFactory}->{RELATIONAL_OPERATOR}, "Sign of the test", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING}, 0);
        $self->addParameter((($type // "\x{110000}") eq ($self->{parameterFactory}->{NUMBER} // "\x{110000}") ? $self->{parameterFactory}->{EXPRESSION} : $type), "Value to compare", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING}, 0);
        my $operatorParamIndex = (((($self->{parameterList}->size() - 2) & 4294967295) ^ 2147483648) - 2147483648);
        my $valueParamIndex = (((($self->{parameterList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{objectInstruction} || $self->{behaviorInstruction}) {
            my $stringBuilder = 'java::lang::StringBuilder'->new();
            $stringBuilder->append($self->{sentence});
            $stringBuilder->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata::_OF_PARAM0_);
            $stringBuilder->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata::_PARAM);
            $stringBuilder->append($operatorParamIndex);
            $stringBuilder->append($self->{commonSeps}->{UNDERSCORE});
            $stringBuilder->append($self->{commonSeps}->{SPACE});
            $stringBuilder->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata::_PARAM);
            $stringBuilder->append($valueParamIndex);
            $stringBuilder->append($self->{commonSeps}->{UNDERSCORE});
            $self->{sentence} = java::lang::Object::jstring($stringBuilder);
        } else {
            my $stringBuilder = 'java::lang::StringBuilder'->new();
            $stringBuilder->append($self->{sentence});
            $stringBuilder->append($self->{commonSeps}->{SPACE});
            $stringBuilder->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata::_PARAM);
            $stringBuilder->append($operatorParamIndex);
            $stringBuilder->append($self->{commonSeps}->{UNDERSCORE});
            $stringBuilder->append($self->{commonSeps}->{SPACE});
            $stringBuilder->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata::_PARAM);
            $stringBuilder->append($valueParamIndex);
            $stringBuilder->append($self->{commonSeps}->{UNDERSCORE});
            $self->{sentence} = java::lang::Object::jstring($stringBuilder);
        }
        return $self;
}


sub setParameterLongDescription {
    my ($self, $longDescription) = @_;
        if ($self->{parameterList}->size() > 0) {
            my $gdParameterMetadata = $self->{parameterList}->get((((($self->{parameterList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $gdParameterMetadata->setLongDescription($longDescription);
        }
        return $self;
}


sub setDefaultValue {
    my ($self, $defaultValue) = @_;
        if ($self->{parameterList}->size() > 0) {
            my $gdParameterMetadata = $self->{parameterList}->get((((($self->{parameterList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $gdParameterMetadata->setDefaultValue($defaultValue);
        }
        return $self;
}


sub setHidden {
    my ($self) = @_;
        $self->{hidden} = 1;
        return $self;
}


sub useStandardOperatorParameters {
    my ($self, $type) = @_;
        $self->{codeExtraInformation}->setManipulatedType($type);
        $self->addParameter($self->{parameterFactory}->{OPERATOR}, "Modification's sign", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING}, 0);
        $self->addParameter((($type // "\x{110000}") eq ($self->{parameterFactory}->{NUMBER} // "\x{110000}") ? $self->{parameterFactory}->{EXPRESSION} : $type), "Value", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING}, 0);
        my $operatorParamIndex = (((($self->{parameterList}->size() - 2) & 4294967295) ^ 2147483648) - 2147483648);
        my $valueParamIndex = (((($self->{parameterList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{objectInstruction} || $self->{behaviorInstruction}) {
            my $stringBuilder = 'java::lang::StringBuilder'->new();
            $stringBuilder->append("Change ");
            $stringBuilder->append($self->{sentence});
            $stringBuilder->append(" of _PARAM0_: ");
            $stringBuilder->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata::_PARAM);
            $stringBuilder->append($operatorParamIndex);
            $stringBuilder->append($self->{commonSeps}->{UNDERSCORE});
            $stringBuilder->append($self->{commonSeps}->{SPACE});
            $stringBuilder->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata::_PARAM);
            $stringBuilder->append($valueParamIndex);
            $stringBuilder->append($self->{commonSeps}->{UNDERSCORE});
            $self->{sentence} = java::lang::Object::jstring($stringBuilder);
        } else {
            my $stringBuilder = 'java::lang::StringBuilder'->new();
            $stringBuilder->append("Change ");
            $stringBuilder->append($self->{sentence});
            $stringBuilder->append(": ");
            $stringBuilder->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata::_PARAM);
            $stringBuilder->append($operatorParamIndex);
            $stringBuilder->append($self->{commonSeps}->{UNDERSCORE});
            $stringBuilder->append($self->{commonSeps}->{SPACE});
            $stringBuilder->append($org::allbinary::gdevelop::extensions::builtin::metadata::GDInstructionMetadata::_PARAM);
            $stringBuilder->append($valueParamIndex);
            $stringBuilder->append($self->{commonSeps}->{UNDERSCORE});
            $self->{sentence} = java::lang::Object::jstring($stringBuilder);
        }
        return $self;
}


sub markAsSimple {
    my ($self) = @_;
        $self->{usageComplexity} = 2;
        return $self;
}


sub markAsAdvanced {
    my ($self) = @_;
        $self->{usageComplexity} = 7;
        return $self;
}


sub markAsComplex {
    my ($self) = @_;
        $self->{usageComplexity} = 9;
        return $self;
}

use java::lang::Object ();
use java::lang::StringBuilder ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::metadata::GDExtraInformation ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata ();

1;

