# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

# Java interface
package org::allbinary::game::layer::SoftJoystickInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub setId {
    my ($self, $id) = @_;
    die "abstract method setId";
}


sub getId {
    my ($self) = @_;
    die "abstract method getId";
}


sub setPoint {
    my ($self, $point) = @_;
    die "abstract method setPoint";
}


sub getPoint {
    my ($self) = @_;
    die "abstract method getPoint";
}


sub setStickForceX {
    my ($self, $stickForceX) = @_;
    die "abstract method setStickForceX";
}


sub setStickForceY {
    my ($self, $stickForceY) = @_;
    die "abstract method setStickForceY";
}


sub StickForceX {
    my ($self) = @_;
    die "abstract method StickForceX";
}


sub StickForceY {
    my ($self) = @_;
    die "abstract method StickForceY";
}

# lazy: use org::allbinary::graphics::GPoint ();

1;

