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

package org::allbinary::game::layout::GDNode;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{nodeStatsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDNodeStatsFactory'} // java::lang::Object::jload('org::allbinary::game::layout::GDNodeStatsFactory'))->getInstance();
    $self->{currentRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance();
    $self->{matchedForElse} = 0 unless exists $self->{matchedForElse};
    $self->{name} = 0 unless exists $self->{name};
}


sub new {
    my ($class, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->init();
    return $self;
}


sub init {
    my ($self) = @_;
}


sub reset {
    my ($self) = @_;
        $self->{currentRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance();
}


# throws Exception
sub process {
    my ($self) = @_;
        return 1;
}


sub processExtensionParams {
    my ($self, $objecArray, $intArray, $longArray, $floatArray) = @_;
        return 1;
}


sub processStats {
    my ($self) = @_;
        $self->{nodeStatsFactory}->push(2, $self->{name});
}


sub processStatsE {
    my ($self) = @_;
        $self->{nodeStatsFactory}->push(3, $self->{name});
}


# throws Exception
sub processReleased_j0 {
    my ($self) = @_;
        $self->processReleasedStats();
        return 1;
}


sub processReleasedStats_j0 {
    my ($self) = @_;
        $self->{nodeStatsFactory}->push(4, $self->{name});
}


# throws Exception
sub processGameKey {
    my ($self, $gameKeyEvent) = @_;
        return 0;
}


# throws Exception
sub processReleased_j1_1 {
    my ($self, $gameKeyEvent) = @_;
        return 0;
}
BEGIN { *processReleased_jsig_GameKeyEvent = \&processReleased_j1_1; }


# throws Exception
sub processKeyAsInteger {
    my ($self, $keyAsInteger) = @_;
        return 0;
}


# throws Exception
sub processReleased_j1_2 {
    my ($self, $keyAsInteger) = @_;
        return 0;
}
BEGIN { *processReleased_jsig_Integer = \&processReleased_j1_2; }

sub processReleased {
    my ($invocant, @arguments) = @_;
    return processReleased_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return processReleased_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method processReleased takes " . scalar(@arguments) . " arguments";
}

sub processReleased_j1 {
    my ($invocant, @arguments) = @_;
    return processReleased_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::game::input::event::GameKeyEvent'));
    return processReleased_j1_2($invocant, @arguments);
}


# throws Exception
sub processMotion {
    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return 0;
}


# throws Exception
sub processScrolling {
    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        return 0;
}


sub processMotionStats {
    my ($self, $motionGestureEvent) = @_;
        $self->{nodeStatsFactory}->push(5, $self->{name});
}


# throws Exception
sub processIndex {
    my ($self, $index) = @_;
        return 0;
}


# throws Exception
sub processIndexStats {
    my ($self, $index) = @_;
        $self->{nodeStatsFactory}->push(6, $self->{name});
}


# throws Exception
sub processEnd {
    my ($self) = @_;
}


# throws Exception
sub processIndexEnd {
    my ($self, $index, $createIndex) = @_;
}


# throws Exception
sub processEndStats {
    my ($self) = @_;
        $self->{nodeStatsFactory}->push(7, $self->{name});
}


# throws Exception
sub processCreate {
    my ($self) = @_;
        if (1) {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
        return 1;
}


# throws Exception
sub processCreateWithGDObject {
    my ($self, $gdObject) = @_;
        if (1) {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
        return 1;
}


# throws Exception
sub processCreateByName {
    my ($self, $gdObject, $createString, $createIndex) = @_;
        if (1) {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
        return 1;
}


# throws Exception
sub processCreateGD {
    my ($self, $gameLayerArray) = @_;
        if (1) {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
        return 1;
}


sub processCreateStats {
    my ($self, $gdObject) = @_;
        $self->{nodeStatsFactory}->push(10, $self->{name});
}


sub processReleasedStats_j1 {
    my ($self, $gdObject) = @_;
        $self->{nodeStatsFactory}->push(11, $self->{name});
}

sub processReleasedStats {
    my ($invocant, @arguments) = @_;
    return processReleasedStats_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return processReleasedStats_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method processReleasedStats takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub processGD {
    my ($self, $gameLayerArray) = @_;
        $self->processGDStats($gameLayerArray);
        return 0;
}


sub processGDStats {
    my ($self, $gameLayerArray) = @_;
        $self->{nodeStatsFactory}->push(14, $self->{name});
}


sub processGDGameLayer {
    my ($self, $gameLayer, $x, $y) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub processGDObject {
    my ($self, $gdObject, $x, $y) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub processSub {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub processMotionSub {
    my ($self, $motionGestureEvent, $lastMotionGestureInput) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub processArraySub {
    my ($self, $gameLayerArray) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub processC {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getReturnValue {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::NullRunnable ();
# lazy: use org::allbinary::game::layout::GDNodeStatsFactory ();

1;

