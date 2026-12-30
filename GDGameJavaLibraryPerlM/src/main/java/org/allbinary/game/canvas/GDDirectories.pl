# Generated Code Do Not Modify

# Host capability for the synchronous, single-directory GDevelop action. 
package org::allbinary::game::canvas::GDDirectories;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $OK = "ok";
our $ERROR = "error";
tie our $service, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDDirectories'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub install {
    my ($class, $service) = @_;
        $org::allbinary::game::canvas::GDDirectories::service = $service;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::canvas::GDDirectories::service;
}


sub desktopPath {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileSystem'))->DesktopPath();
}


sub documentsPath {
    my ($self) = @_;
        return "";
}


sub makeDirectory {
    my ($self, $path) = @_;
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();

1;

