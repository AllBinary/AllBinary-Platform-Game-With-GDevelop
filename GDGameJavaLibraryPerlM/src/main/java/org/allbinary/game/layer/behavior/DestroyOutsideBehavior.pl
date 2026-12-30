#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

package org::allbinary::game::layer::behavior::DestroyOutsideBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::behavior::GDBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{gdUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub process_j3 {
    my ($self, $gameLayerList, $index, $graphics) = @_;
        return $self->process($gameLayerList, $index, $graphics, 0);
}


sub process_j4 {
    my ($self, $gameLayerList, $index, $graphics, $border) = @_;
        return $self->process($gameLayerList, $index, $graphics, $border, $self->SceneWindowWidth(), $self->SceneWindowHeight());
}


sub process_j6 {
    my ($self, $gameLayerList, $index, $graphics, $border, $sceneWidth, $sceneHeight) = @_;
        my $gameLayer = $gameLayerList->get($index);
        my $gdObject = $gameLayer->{gdObject};
        if (!defined($gdObject)) {
            return 0;
        }
        if ((0 + $gdObject->{xP}) > (((($sceneWidth + $gdObject->Width($graphics)) & 4294967295) ^ 2147483648) - 2147483648) + $border) {
            return 1;
        }
        if ((0 + $gdObject->{yP}) > (((($sceneHeight + $gdObject->Height($graphics)) & 4294967295) ^ 2147483648) - 2147483648) + $border) {
            return 1;
        }
        if ((((((0 + $gdObject->{yP}) + $gdObject->Height($graphics)) & 4294967295) ^ 2147483648) - 2147483648) < -$border) {
            return 1;
        }
        if ((((((0 + $gdObject->{xP}) + $gdObject->Width($graphics)) & 4294967295) ^ 2147483648) - 2147483648) < -$border) {
            return 1;
        }
        return 0;
}

sub process {
    my ($invocant, @arguments) = @_;
    return process_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return process_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return process_j6($invocant, @arguments) if scalar(@arguments) == 6;
    return $invocant->SUPER::process(@arguments) if __PACKAGE__->can('SUPER::process');
    die "No method process takes " . scalar(@arguments) . " arguments";
}


sub SceneWindowWidth {
    my ($self) = @_;
    return $self->SUPER::SceneWindowWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::SceneWindowWidth');
        return $self->{gdUtil}->SceneWindowWidth();
}


sub SceneWindowHeight {
    my ($self) = @_;
    return $self->SUPER::SceneWindowHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::SceneWindowHeight');
        return $self->{gdUtil}->SceneWindowHeight();
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::layer::behavior::GDBehavior ();

1;

