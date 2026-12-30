# Generated Code Do Not Modify

# Capture the game's published frame through the current rendering backend. 
package org::allbinary::game::layout::GDScreenshot;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $backend, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layout::GDScreenshot'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub install {
    my ($class, $service) = @_;
        $org::allbinary::game::layout::GDScreenshot::backend = $service;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layout::GDScreenshot::backend;
}


sub desktopPath {
    my ($self) = @_;
        return 'java::io::File'->new('java::lang::System'->getProperty("user.home"), "Desktop")->getPath();
}


# throws Exception
sub save {
    my ($self, $filename) = @_;
        die java::lang::Throwable::jnew('java::lang::UnsupportedOperationException', "No screenshot backend installed");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::File ();
use java::lang::System ();

1;

