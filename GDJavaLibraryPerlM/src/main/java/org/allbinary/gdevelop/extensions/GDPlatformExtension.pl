# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::GDPlatformExtension;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::gdevelop::extensions::builtin::metadata::GDBehaviorMetadata';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::extensions::GDPlatformExtension'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NAMESPACE_SEP} = "::";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::gdevelop::extensions::GDPlatformExtension::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($org::allbinary::gdevelop::project::GDProjectBehavior::NULL_GDBEHAVIOR // java::lang::Object::jstatic('org::allbinary::gdevelop::project::GDProjectBehavior', 'NULL_GDBEHAVIOR')), ($org::allbinary::gdevelop::project::GDProjectBehaviorsSharedData::NULL_GDBEHAVIORSHAREDDATA // java::lang::Object::jstatic('org::allbinary::gdevelop::project::GDProjectBehaviorsSharedData', 'NULL_GDBEHAVIORSHAREDDATA')));
    _init_fields($self);
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::gdevelop::extensions::builtin::metadata::GDBehaviorMetadata ();
use org::allbinary::gdevelop::project::GDProjectBehavior ();
use org::allbinary::gdevelop::project::GDProjectBehaviorsSharedData ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

