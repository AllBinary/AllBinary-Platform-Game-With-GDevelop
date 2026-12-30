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

package org::allbinary::game::layout::CallStackGDNodeStats;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{SIZE} = 16;
    $self->{callStack} = [map { [(0) x (6000)] } 1 .. ($self->{SIZE})];
    $self->{total} = 0;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub reset {
    my ($self) = @_;
        for (my $index2 = 0; $index2 < $self->{SIZE}; $index2++) {
            for (my $index = 0; $index < $self->{total}; $index++) {
                $self->{callStack}->[$index2]->[$index] = 0;
            }
        }
        $self->{total} = 0;
}


sub push {
    my ($self, $index, $name) = @_;
        $self->{callStack}->[$index]->[$self->{total}++] = $name;
}


sub log {
    my ($self, $stringBuilder, $anyType) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $stringBuilder->delete(0, java::lang::Object::jstring_call($stringBuilder, 'length'));
        for (my $index2 = 0; $index2 < $self->{total}; $index2++) {
            for (my $index = 0; $index < $self->{SIZE}; $index++) {
                if ($self->{callStack}->[$index]->[$index2] != 0) {
                    $stringBuilder->appendint($index2);
                    $stringBuilder->append($commonSeps->{COLON});
                    $stringBuilder->appendint($index);
                    $stringBuilder->append($commonSeps->{COLON});
                    $stringBuilder->appendint($self->{callStack}->[$index]->[$index2]);
                    $stringBuilder->append($commonSeps->{SEMICOLON});
                    if (java::lang::Object::jstring_call($stringBuilder, 'length') > 256) {
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuilder), $anyType, $commonStrings->{PROCESS});
                        $stringBuilder->delete(0, java::lang::Object::jstring_call($stringBuilder, 'length'));
                    }
                }
            }
        }
        if (java::lang::Object::jstring_call($stringBuilder, 'length') > 0) {
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuilder), $anyType, $commonStrings->{PROCESS});
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

