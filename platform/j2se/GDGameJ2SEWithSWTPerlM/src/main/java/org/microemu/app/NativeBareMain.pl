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

package org::microemu::app::NativeBareMain;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub main {
    my ($class, $args) = @_;
        ($java::lang::Object::jloaded{'org::microemu::app::BareMain'} // java::lang::Object::jload('org::microemu::app::BareMain'))->main2($args, "GDGameMIDlet", "/gd_icon.ico", 1280, 720, 0, 0);
}

use java::lang::Object ();
# lazy: use org::microemu::app::BareMain ();

1;

