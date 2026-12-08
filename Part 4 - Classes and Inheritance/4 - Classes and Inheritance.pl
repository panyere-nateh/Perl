use strict;
use warnings;
use lib '.';
use Person; 
use Student; 

#Creating Person objects
my $person1 = Person->new( #creating a person object called Alex
    name => 'Alex',
    age => 20,
);

print "$person1\n";

my $person2 = Person->new( #creating a person object called Bob
    name => 'Bob',
    age => 50,
);

print "$person2\n";

#Creating Student objects
my $student1 = Student->new( 
    name => 'Louis',
    age => 21,
    school => 'Northeastern',
    major => 'Literature'
);

print "$student1\n";

my $student2 = Student->new( 
    name => 'Hannah',
    age => 18,
    school => 'Brown',
    major => 'Engineering'
);

print "$student2\n";
