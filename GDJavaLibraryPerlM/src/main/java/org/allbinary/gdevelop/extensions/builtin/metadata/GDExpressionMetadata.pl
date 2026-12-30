# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::metadata::GDExpressionMetadata;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{parameterFactory} = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory'))->getInstance();
    $self->{returnType} = undef unless exists $self->{returnType};
    $self->{fullname} = undef unless exists $self->{fullname};
    $self->{description} = undef unless exists $self->{description};
    $self->{group} = undef unless exists $self->{group};
    $self->{smallIconFilename} = undef unless exists $self->{smallIconFilename};
    $self->{extensionNamespace} = undef unless exists $self->{extensionNamespace};
    $self->{isPrivate} = 0 unless exists $self->{isPrivate};
    $self->{parameterMetadataList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{shown} = 0 unless exists $self->{shown};
    $self->{helpPath} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class, $returnType, $extensionNamespace, $name, $fullname, $description, $group, $smallicon) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{returnType} = $returnType;
        $self->{extensionNamespace} = $extensionNamespace;
        $self->{fullname} = $fullname;
        $self->{description} = $description;
        $self->{group} = $group;
        $self->{shown} = 1;
        $self->{smallIconFilename} = $smallicon;
        $self->{isPrivate} = 0;
    return $self;
}


sub addParameter {
    my ($self, $type, $description, $optionalObjectType, $parameterIsOptional) = @_;
        my $supplementaryInformation = (($self->{parameterFactory}->isObject($type) || $self->{parameterFactory}->isBehavior($type)) ? (((length($optionalObjectType) == 0) ? $self->{stringUtil}->{EMPTY_STRING} : ($self->{extensionNamespace} // 'null') . ($optionalObjectType // 'null'))) : $optionalObjectType);
        my $parameterMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata'))->new($type, $supplementaryInformation, $parameterIsOptional, $description, 0);
        $self->{parameterMetadataList}->add($parameterMetadata);
        return $self;
}


sub addCodeOnlyParameter {
    my ($self, $type, $supplementaryInformation) = @_;
        my $parameterMetadata = ($java::lang::Object::jloaded{'org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata'} // java::lang::Object::jload('org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata'))->new($type, $supplementaryInformation, 0, $self->{stringUtil}->{EMPTY_STRING}, 1);
        $self->{parameterMetadataList}->add($parameterMetadata);
        return $self;
}


sub setHidden {
    my ($self) = @_;
        $self->{shown} = 0;
        return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory ();
# lazy: use org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterMetadata ();

1;

