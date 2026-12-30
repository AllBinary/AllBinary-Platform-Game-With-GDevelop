# 
# To change this template, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify

package org::allbinary::game::layer::GDFlagResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::FlagGameResources';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::layer::GDFlagResources::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::layer::GDFlagResources::instance = 'org::allbinary::game::layer::GDFlagResources'->new();
        }
        return $org::allbinary::game::layer::GDFlagResources::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
        my $ROOT = "/gd_flag";
        my $SMALL = "_64_by_64.png";
        my $MEDIUM = $SMALL;
        my $SIZE_FOUR = $SMALL;
        my $SIZE_FIVE = $SMALL;
        my $SIZE_SIX = $SMALL;
        my $SIZE = [$SMALL, $MEDIUM, $SIZE_FOUR, $SIZE_FIVE, $SIZE_SIX];
        $self->SUPER::init($ROOT, $SIZE);
        $self->{NAME} = "Player Waypoint";
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::layer::waypoint::FlagGameResources ();
# lazy: use org::allbinary::logic::NullUtil ();

1;

