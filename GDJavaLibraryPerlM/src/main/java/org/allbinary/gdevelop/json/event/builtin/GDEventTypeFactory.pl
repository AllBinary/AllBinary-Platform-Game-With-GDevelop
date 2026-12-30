# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify

package org::allbinary::gdevelop::json::event::builtin::GDEventTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::json::event::builtin::GDEventTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{COMMENT} = "BuiltinCommonInstructions::Comment";
    $self->{FOR_EACH} = "BuiltinCommonInstructions::ForEach";
    $self->{FOR_EACH_CHILD} = "BuiltinCommonInstructions::ForEachChild";
    $self->{GROUP} = "BuiltinCommonInstructions::Group";
    $self->{LINK} = "BuiltinCommonInstructions::Link";
    $self->{REPEAT} = "BuiltinCommonInstructions::Repeat";
    $self->{STANDARD} = "BuiltinCommonInstructions::Standard";
    $self->{WHILE} = "BuiltinCommonInstructions::While";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::gdevelop::json::event::builtin::GDEventTypeFactory::instance;
}


sub get {
    my ($self, $type) = @_;
        if (($type cmp $self->{COMMENT}) == 0) {
            return $self->{COMMENT};
        } elsif (($type cmp $self->{FOR_EACH}) == 0) {
            return $self->{FOR_EACH};
        } elsif (($self->{FOR_EACH_CHILD} eq ($type // "\x{110000}")) || ("BuiltinCommonInstructions::ForEachChildVariable" eq ($type // "\x{110000}"))) {
            return $self->{FOR_EACH_CHILD};
        } elsif (($type cmp $self->{GROUP}) == 0) {
            return $self->{GROUP};
        } elsif (($type cmp $self->{LINK}) == 0) {
            return $self->{LINK};
        } elsif (($type cmp $self->{REPEAT}) == 0) {
            return $self->{REPEAT};
        } elsif (($type cmp $self->{STANDARD}) == 0) {
            return $self->{STANDARD};
        } elsif (($type cmp $self->{WHILE}) == 0) {
            return $self->{WHILE};
        }
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

