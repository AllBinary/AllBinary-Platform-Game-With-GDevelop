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

package org::allbinary::game::canvas::GDVariableNameUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDVariableNameUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NOT_FOUND} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GDVariableNameUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub convert_j2_1 {
    my ($self, $old, $value) = @_;
        return ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value)) ? int(($value) // java::lang::Object::jnpe()) : $old);
}
BEGIN { *convert_jsig_INT_Object = \&convert_j2_1; }


sub convert_j2_2 {
    my ($self, $old, $value) = @_;
        return ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value)) ? int(($value) // java::lang::Object::jnpe()) : $old);
}
BEGIN { *convert_jsig_LONG_Object = \&convert_j2_2; }


sub convert_j2_3 {
    my ($self, $old, $value) = @_;
        return ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value)) ? (($value) // java::lang::Object::jnpe()) : $old);
}
BEGIN { *convert_jsig_FLOAT_Object = \&convert_j2_3; }


sub convert_j2_4 {
    my ($self, $old, $value) = @_;
        return ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value)) ? (($value) // java::lang::Object::jnpe()) : $old);
}
BEGIN { *convert_jsig_DOUBLE_Object = \&convert_j2_4; }


sub convert_j2_5 {
    my ($self, $old, $value) = @_;
        return ((Scalar::Util::blessed($value) && $value->isa('Boolean')) ? (($value) // java::lang::Object::jnpe()) : $old);
}
BEGIN { *convert_jsig_BOOLEAN_Object = \&convert_j2_5; }


sub arrayValue {
    my ($self, $current, $value) = @_;
        if (defined($value) && java::lang::Object::jsame(ref($current), ref($value))
            ) {
            return $value;
        }
        return $current;
}


sub convert_j2_6 {
    my ($self, $old, $value) = @_;
        return java::lang::Object::jstring($value);
}
BEGIN { *convert_jsig_String_Object = \&convert_j2_6; }

sub convert {
    my ($invocant, @arguments) = @_;
    return convert_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method convert takes " . scalar(@arguments) . " arguments";
}

sub convert_j2 {
    my ($invocant, @arguments) = @_;
    return convert_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return convert_j2_2($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return convert_j2_3($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return convert_j2_4($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return convert_j2_5($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return convert_j2_6($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::NullUtil ();

1;

