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

package org::allbinary::game::canvas::GDGameHelpPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::paint::help::HelpPaintable';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDGameHelpPaintable'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GDGameHelpPaintable::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new("Help Screen", ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED});
        # super(...) made $self above
        $self->setInputInfoP(["Line 1", "Line 2"]);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::paint::help::HelpPaintable ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();

1;

