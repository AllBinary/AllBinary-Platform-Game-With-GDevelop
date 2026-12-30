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

package org::allbinary::game::layout::CallCountGDNodeStats;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{TOTAL_CALLS} = "total calls: ";
    $self->{SIZE} = 16;
    $self->{totalCalls} = [map { [(0) x (15000)] } 1 .. ($self->{SIZE})];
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
            for (my $index = 0; $index < 15000; $index++) {
                $self->{totalCalls}->[$index2]->[$index] = 0;
            }
        }
}


sub push {
    my ($self, $index, $name) = @_;
        $self->{totalCalls}->[$index]->[$name] = do { use integer; $self->{totalCalls}->[$index]->[$name] + 1 };
}


sub log {
    my ($self, $stringBuilder) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $stringBuilder->delete(0, java::lang::Object::jstring_call($stringBuilder, 'length'));
        $stringBuilder->append($self->{TOTAL_CALLS});
        for (my $index = 0; $index < $self->{SIZE}; $index++) {
            for (my $index2 = 0; $index2 < 15000; $index2++) {
                if ($self->{totalCalls}->[$index]->[$index2] > 20) {
                    $stringBuilder->appendint($index);
                    $stringBuilder->append($commonSeps->{COLON});
                    $stringBuilder->appendint($index2);
                    $stringBuilder->append($commonSeps->{COLON});
                    $stringBuilder->appendlong($self->{totalCalls}->[$index]->[$index2]);
                }
            }
        }
        $stringBuilder->append($commonSeps->{NEW_LINE});
        if (java::lang::Object::jstring_call($stringBuilder, 'length') > ((((length($self->{TOTAL_CALLS}) + 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuilder), $self, $commonStrings->{PROCESS});
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

