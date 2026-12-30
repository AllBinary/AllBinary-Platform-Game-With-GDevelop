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

package org::allbinary::media::audio::music::MusicManagerFactory;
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


sub createMusicManager {
    my ($class, $list) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::media::audio::music::MusicManager'} // java::lang::Object::jload('org::allbinary::media::audio::music::MusicManager'))->new(($java::lang::Object::jloaded{'org::allbinary::media::audio::music::MusicService'} // java::lang::Object::jload('org::allbinary::media::audio::music::MusicService')), $list);
}

use java::lang::Object ();
# lazy: use org::allbinary::media::audio::music::MusicManager ();
# lazy: use org::allbinary::media::audio::music::MusicService ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

