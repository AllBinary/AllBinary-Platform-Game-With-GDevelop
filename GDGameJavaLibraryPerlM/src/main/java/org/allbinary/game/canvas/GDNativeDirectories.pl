# Generated Code Do Not Modify

# Native host opt-in. Only single folder names under existing, trusted roots are writable. 
package org::allbinary::game::canvas::GDNativeDirectories;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::canvas::GDDirectories';


sub _init_fields {
    my ($self) = @_;
    $self->{desktop} = undef unless exists $self->{desktop};
    $self->{documents} = undef unless exists $self->{documents};
}


sub installConfigured {
    my ($class) = @_;
        my $root = 'java::lang::System'->getProperty("allbinary.gd.directoryRoot", "");
        if ((length($root) == 0)) {
            return;
        }
        try {
            'org::allbinary::game::canvas::GDDirectories'->install('org::allbinary::game::canvas::GDNativeDirectories'->new('java::io::File'->new($root)));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::io::IOException') || $jexception->isa('java::lang::SecurityException')) { my $invalidRoot = $jexception;
            'org::allbinary::game::canvas::GDDirectories'->install('org::allbinary::game::canvas::GDDirectories'->new());
            } else { die $jexception; }}
}


sub new {
    my ($class, $root) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        my $approved = 'org::allbinary::game::canvas::GDNativeDirectories'->existing($root);
        $self->{desktop} = 'org::allbinary::game::canvas::GDNativeDirectories'->existing('java::io::File'->new($approved, "Desktop"));
        $self->{documents} = 'org::allbinary::game::canvas::GDNativeDirectories'->existing('java::io::File'->new($approved, "Documents"));
    return $self;
}


# throws IOException
sub existing {
    my ($class, $directory) = @_;
        if (!($directory->isAbsolute()) || !defined($directory->getParentFile()) || !(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileSystem'))->getInstance()->isDirectory($directory->getPath())) || !(java::lang::Object::jequals($directory, $directory->getCanonicalFile()))) {
            die java::lang::Throwable::jnew('java::io::IOException', "Expected an existing, canonical directory");
        }
        return $directory;
}


sub desktopPath {
    my ($self) = @_;
    return $self->SUPER::desktopPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::desktopPath');
        return $self->{desktop}->getPath();
}


sub documentsPath {
    my ($self) = @_;
    return $self->SUPER::documentsPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::documentsPath');
        return $self->{documents}->getPath();
}


sub validLeaf {
    my ($class, $name) = @_;
        if ((length($name) == 0) || length($name) > 255 || !(($name eq ($name =~ s/^\s+|\s+$//gr))) || (substr($name, -length(".")) eq ".")) {
            return 0;
        }
        for (my $index = 0; $index < length($name); $index++) {
            my $c = (($index) >= 0 && ($index) < length($name) ? substr($name, $index, 1) : java::lang::Object::jsioobe($index, $name));
            if (!('Character'->isLetterOrDigit($c)) && $c ne " " && $c ne "_" && $c ne "-" && $c ne ".") {
                return 0;
            }
        }
        my $dot = index($name, ".");
        my $base = java::lang::Object::jstring_call((($dot < 0 ? $name : (($dot) <= length($name) && ($dot) >= 0 ? substr($name, 0, ($dot)) : java::lang::Object::jsubstring($name, 0, ($dot))))), 'trim');
        if ((length($base) == 0) || (lc($base) eq lc("con")) || (lc($base) eq lc("prn")) || (lc($base) eq lc("aux")) || (lc($base) eq lc("nul"))) {
            return 0;
        }
        return length($base) != 4 || !(((3 < length($base) ? substr($base, 3, 1) : java::lang::Object::jsioobe(3, $base)) =~ /^\d$/)) || (!($base->regionMatches(1, 0, "com", 0, 3)) && !($base->regionMatches(1, 0, "lpt", 0, 3)));
}


sub makeDirectory {
    my ($self, $path) = @_;
    return $self->SUPER::makeDirectory(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::makeDirectory');
        try {
            my $parent = undef;
            if ((index($path, ($self->desktopPath() // 'null') . ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileSystem'))->PathDelimiter()) == 0)) {
                $parent = $self->{desktop};
            } elsif ((index($path, ($self->documentsPath() // 'null') . ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileSystem'))->PathDelimiter()) == 0)) {
                $parent = $self->{documents};
            } else {
                return 0;
            }
            my $leaf = do { my $js = $path; my $jsb = java::lang::Object::jstring_call($parent->getPath(), 'length') + 1; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
            if (!('org::allbinary::game::canvas::GDNativeDirectories'->validLeaf($leaf))) {
                return 0;
            }
            my $child = 'java::io::File'->new('org::allbinary::game::canvas::GDNativeDirectories'->existing($parent), $leaf);
            if (!(java::lang::Object::jequals($child, $child->getCanonicalFile())) || ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileSystem'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileSystem'))->getInstance()->isDirectoryOrFile($child->getPath())) {
                return 0;
            }
            return $child->mkdir();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::io::IOException') || $jexception->isa('java::lang::SecurityException')) { my $invalidDirectory = $jexception;
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::io::File ();
# use java::io::IOException ();
# lazy: use org::allbinary::logic::io::file::AbFileSystem ();
# lazy: use org::allbinary::logic::io::file::FileSystem ();
use org::allbinary::game::canvas::GDDirectories ();
use java::lang::System ();

1;

