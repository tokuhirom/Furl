requires 'perl', '5.024';

requires 'HTTP::Parser::XS' => 0.11;
requires 'Mozilla::CA';
requires 'MIME::Base64';
requires 'Class::Accessor::Lite';
requires 'Encode';
requires 'Scalar::Util';
requires 'Socket';
requires 'Time::HiRes';

suggests 'HTTP::Headers'; # Furl::Headers
suggests 'HTTP::Request'; # Furl::Request
suggests 'HTTP::Response'; # Furl::Response

recommends 'Net::IDN::Encode';    # for International Domain Name
recommends 'IO::Socket::SSL';     # for SSL
recommends 'Compress::Raw::Zlib'; # for Content-Encoding
recommends 'HTTP::CookieJar';

on test => sub {
    requires 'Test::More' => 0.96;    # done_testing, subtest
    requires 'Test::TCP'  => '2.11';
    requires 'Test::Requires';
    requires 'File::Temp';
    suggests 'Test::Fake::HTTPD';
    suggests 'HTTP::Proxy';
    suggests 'HTTP::Server::PSGI';
    suggests 'Plack::Loader';
    suggests 'Plack::Request';
    suggests 'Starlet::Server';
    suggests 'Test::SharedFork';
    suggests 'URI';
    suggests 'parent';
    suggests 'Plack';
    suggests 'Test::Valgrind';
    suggests 'HTTP::CookieJar';
    suggests 'HTTP::Body';
};

on develop => sub {
    # Optional modules used by tests (via Test::Requires), so that
    # `cpanm --installdeps --with-develop .` runs every test before a release.
    requires 'Compress::Raw::Zlib';
    requires 'HTTP::Body';
    requires 'HTTP::CookieJar';
    requires 'HTTP::Headers';
    requires 'HTTP::Proxy';
    requires 'HTTP::Request';
    requires 'HTTP::Response';
    requires 'IO::Callback';
    requires 'IO::Socket::SSL';
    requires 'Net::DNS::Lite';
    requires 'Net::IDN::Encode';
    requires 'Plack';
    requires 'Plack::Middleware::Deflater';
    requires 'Starlet';
    requires 'Test::Fake::HTTPD';
    requires 'Test::LeakTrace';
    requires 'URI';

    # For benchmarks under author/
    suggests 'Child';
    suggests 'Getopt::Long';
    suggests 'HTTP::Lite';
    suggests 'LWP::UserAgent';
    suggests 'Starman';
    suggests 'WWW::Curl::Easy', '4.14';
    suggests 'autodie';
    suggests 'parent';
};

