# Generated Code Do Not Modify

package org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{OBJECT} = "anyType";
    $self->{OBJECT_PTR} = "objectPtr";
    $self->{OBJECT_LIST} = "objectList";
    $self->{OBJECT_LIST_WITHOUT_PICKING} = "objectListWithoutPicking";
    $self->{BEHAVIOR} = "behavior";
    $self->{NUMBER} = "number";
    $self->{EXPRESSION} = "expression";
    $self->{CAMERA} = "camera";
    $self->{FORCE_MULTIPLIER} = "forceMultiplier";
    $self->{STRING} = "string";
    $self->{LAYER} = "layer";
    $self->{COLOR} = "color";
    $self->{FILE} = "file";
    $self->{JOY_AXIS} = "joyaxis";
    $self->{STRING_WITH_SELECTOR} = "stringWithSelector";
    $self->{SCENE_NAME} = "sceneName";
    $self->{OBJECT_POINT_NAME} = "objectPointName";
    $self->{OBJECT_ANIMATION_NAME} = "objectAnimationName";
    $self->{VARIABLE} = "variable";
    $self->{OBJECT_VAR} = "objectvar";
    $self->{GLOBAL_VAR} = "globalvar";
    $self->{SCENE_VAR} = "scenevar";
    $self->{RELATIONAL_OPERATOR} = "relationalOperator";
    $self->{OPERATOR} = "operator";
    $self->{TRUE_OR_FALSE} = "trueorfale";
    $self->{YES_OR_NO} = "yesorno";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::gdevelop::extensions::builtin::metadata::GDParameterFactory::instance;
}


sub get {
    my ($self, $parameterType) = @_;
        if (($parameterType cmp $self->{OBJECT}) == 0) {
            return $self->{OBJECT};
        } elsif (($parameterType cmp $self->{OBJECT_PTR}) == 0) {
            return $self->{OBJECT_PTR};
        } elsif (($parameterType cmp $self->{OBJECT_LIST}) == 0) {
            return $self->{OBJECT_LIST};
        } elsif (($parameterType cmp $self->{OBJECT_LIST_WITHOUT_PICKING}) == 0) {
            return $self->{OBJECT_LIST_WITHOUT_PICKING};
        } elsif (($parameterType cmp $self->{BEHAVIOR}) == 0) {
            return $self->{BEHAVIOR};
        } elsif (($parameterType cmp $self->{NUMBER}) == 0) {
            return $self->{NUMBER};
        } elsif (($parameterType cmp $self->{EXPRESSION}) == 0) {
            return $self->{EXPRESSION};
        } elsif (($parameterType cmp $self->{CAMERA}) == 0) {
            return $self->{CAMERA};
        } elsif (($parameterType cmp $self->{FORCE_MULTIPLIER}) == 0) {
            return $self->{FORCE_MULTIPLIER};
        } elsif (($parameterType cmp $self->{STRING}) == 0) {
            return $self->{STRING};
        } elsif (($parameterType cmp $self->{LAYER}) == 0) {
            return $self->{LAYER};
        } elsif (($parameterType cmp $self->{COLOR}) == 0) {
            return $self->{COLOR};
        } elsif (($parameterType cmp $self->{FILE}) == 0) {
            return $self->{FILE};
        } elsif (($parameterType cmp $self->{JOY_AXIS}) == 0) {
            return $self->{JOY_AXIS};
        } elsif (($parameterType cmp $self->{STRING_WITH_SELECTOR}) == 0) {
            return $self->{STRING_WITH_SELECTOR};
        } elsif (($parameterType cmp $self->{SCENE_NAME}) == 0) {
            return $self->{SCENE_NAME};
        } elsif (($parameterType cmp $self->{OBJECT_POINT_NAME}) == 0) {
            return $self->{OBJECT_POINT_NAME};
        } elsif (($parameterType cmp $self->{OBJECT_ANIMATION_NAME}) == 0) {
            return $self->{OBJECT_ANIMATION_NAME};
        } elsif (($parameterType cmp $self->{VARIABLE}) == 0) {
            return $self->{VARIABLE};
        } elsif (($parameterType cmp $self->{OBJECT_VAR}) == 0) {
            return $self->{OBJECT_VAR};
        } elsif (($parameterType cmp $self->{GLOBAL_VAR}) == 0) {
            return $self->{GLOBAL_VAR};
        } elsif (($parameterType cmp $self->{SCENE_VAR}) == 0) {
            return $self->{SCENE_VAR};
        } elsif (($parameterType cmp $self->{RELATIONAL_OPERATOR}) == 0) {
            return $self->{RELATIONAL_OPERATOR};
        } else {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
}


sub isObject {
    my ($self, $parameterType) = @_;
        return ($parameterType // "\x{110000}") eq $self->{OBJECT} || ($parameterType // "\x{110000}") eq $self->{OBJECT_PTR} || ($parameterType // "\x{110000}") eq $self->{OBJECT_LIST} || ($parameterType // "\x{110000}") eq $self->{OBJECT_LIST_WITHOUT_PICKING};
}


sub isBehavior {
    my ($self, $parameterType) = @_;
        return ($parameterType // "\x{110000}") eq $self->{BEHAVIOR};
}


sub isExpression {
    my ($self, $type, $parameterType) = @_;
        if (($type // "\x{110000}") eq $self->{NUMBER}) {
            return ($parameterType // "\x{110000}") eq $self->{EXPRESSION} || ($parameterType // "\x{110000}") eq $self->{CAMERA} || ($parameterType // "\x{110000}") eq $self->{FORCE_MULTIPLIER};
        } elsif (($type // "\x{110000}") eq "string") {
            return ($parameterType // "\x{110000}") eq $self->{STRING} || ($parameterType // "\x{110000}") eq $self->{LAYER} || ($parameterType // "\x{110000}") eq $self->{COLOR} || ($parameterType // "\x{110000}") eq $self->{FILE} || ($parameterType // "\x{110000}") eq $self->{JOY_AXIS} || ($parameterType // "\x{110000}") eq $self->{STRING_WITH_SELECTOR} || ($parameterType // "\x{110000}") eq $self->{SCENE_NAME} || ($parameterType // "\x{110000}") eq $self->{OBJECT_POINT_NAME} || ($parameterType // "\x{110000}") eq $self->{OBJECT_ANIMATION_NAME};
        } elsif (($type // "\x{110000}") eq $self->{VARIABLE}) {
            return ($parameterType // "\x{110000}") eq $self->{OBJECT_VAR} || ($parameterType // "\x{110000}") eq $self->{GLOBAL_VAR} || ($parameterType // "\x{110000}") eq $self->{SCENE_VAR};
        }
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

