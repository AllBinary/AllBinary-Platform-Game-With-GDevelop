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

package org::allbinary::logic::system::security::licensing::GDGamePCClientInformation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::system::security::licensing::AbeClientInformation';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::security::licensing::GDGamePCClientInformation'->new() };
our $PC_DESC = "PC";


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new((($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameSoftwareInfo'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameSoftwareInfo'))->getInstance()->getName() // 'null') . ($org::allbinary::logic::system::security::licensing::GDGamePCClientInformation::PC_DESC // 'null'), ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameSoftwareInfo'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameSoftwareInfo'))->getInstance()->getVersion(), (($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameSoftwareInfo'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameSoftwareInfo'))->getInstance()->getName() // 'null') . ($org::allbinary::logic::system::security::licensing::GDGamePCClientInformation::PC_DESC // 'null') . (($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameSoftwareInfo'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameSoftwareInfo'))->getInstance()->getVersion() // 'null'), ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDGameSoftwareInfo'} // java::lang::Object::jload('org::allbinary::game::canvas::GDGameSoftwareInfo'))->getInstance()->toShortString());
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::game::canvas::GDGameSoftwareInfo ();
use org::allbinary::logic::system::security::licensing::AbeClientInformation ();

1;

