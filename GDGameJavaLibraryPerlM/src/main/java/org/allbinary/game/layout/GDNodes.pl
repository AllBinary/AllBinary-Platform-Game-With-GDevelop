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

package org::allbinary::game::layout::GDNodes;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{runnableList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub process {
    my ($self) = @_;
        my $gdNode = undef;
        my $size2 = $self->{runnableList}->size();
        for (my $index = 0; $index < $size2; $index++) {
            $gdNode = $self->{runnableList}->get($index);
            $gdNode->{currentRunnable}->run();
        }
}


sub clear {
    my ($self) = @_;
        my $gdNode = undef;
        my $size2 = $self->{runnableList}->size();
        for (my $index = 0; $index < $size2; $index++) {
            $gdNode = $self->{runnableList}->get($index);
            $gdNode->{currentRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance();
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::NullRunnable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

