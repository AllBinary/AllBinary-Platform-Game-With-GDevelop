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

package org::allbinary::game::layer::GDPrimitiveDrawingAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface','org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{clearBetweenFrames} = 0 unless exists $self->{clearBetweenFrames};
    $self->{absolute} = 0 unless exists $self->{absolute};
    $self->{filled} = 0 unless exists $self->{filled};
    $self->{outlineSize} = 0 unless exists $self->{outlineSize};
    $self->{outlineColor} = 0 unless exists $self->{outlineColor};
    $self->{fillColor} = 0 unless exists $self->{fillColor};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new5($class, @arguments) if scalar(@arguments) == 5;
    return _new6($class, @arguments) if scalar(@arguments) == 6;
    die "No constructor of GDPrimitiveDrawingAnimationFactory takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = _new5($class, 0, 1, 1, 0, 0xffffff);
        # this(...) made $self above
    return $self;
}


sub _new5 {
    my ($class, $absolute, $filled, $outlineSize, $outlineColor, $fillColor) = @_;
    my $self = _new6($class, $absolute, $filled, $outlineSize, $outlineColor, $fillColor, 1);
        # this(...) made $self above
    return $self;
}


sub _new6 {
    my ($class, $absolute, $filled, $outlineSize, $outlineColor, $fillColor, $clearBetweenFrames) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{clearBetweenFrames} = $clearBetweenFrames;
        $self->{absolute} = $absolute;
        $self->{filled} = $filled;
        $self->{outlineSize} = List::Util::max(0, $outlineSize);
        $self->{outlineColor} = $outlineColor;
        $self->{fillColor} = $fillColor;
    return $self;
}


sub drawing {
    my ($self) = @_;
        my $drawing = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDPrimitiveDrawing'} // java::lang::Object::jload('org::allbinary::game::layer::GDPrimitiveDrawing'))->new();
        $drawing->{clearBetweenFrames} = $self->{clearBetweenFrames};
        $drawing->{absolute} = $self->{absolute};
        $drawing->{filled} = $self->{filled};
        $drawing->{outlineSize} = $self->{outlineSize};
        $drawing->color(0, $self->{outlineColor});
        $drawing->color(1, $self->{fillColor});
        return $drawing;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        return $self->drawing();
}


# throws Exception
sub getInstanceAnimation {
    my ($self, $animationInterface) = @_;
        return $self->drawing();
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();

1;

