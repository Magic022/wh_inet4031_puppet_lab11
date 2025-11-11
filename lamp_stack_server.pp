# lamp_stack_server.pp
# Puppet manifest to define the "LAMP Stack" server role

# Install Apache
package { 'apache2':
  ensure => installed,
}

# Install PHP
package { 'php':
  ensure  => installed,
  notify  => Service['apache2'],
  require => [ Package['apache2'] ],
}

# Install libapache2-mod-php (PHP module for Apache)
package { 'libapache2-mod-php':
  ensure  => installed,
  notify  => Service['apache2'],
  require => [ Package['php'], Package['apache2'] ],
}

# Install PHP CLI (command line interface for PHP)
package { 'php-cli':
  ensure  => installed,
  require => [ Package['php'] ],
}

file { '/var/www/html/phpinfo.php':
  source  => '/home/vboxuser/phpinfo.php',
  notify  => Service['apache2'],
  require => [ Package['apache2'] ],
}

# Install PHP MySQL module (to connect PHP and MySQL)
package { 'php-mysql':
  ensure  => installed,
  require => [ Package['php'] ],
}

# Install MySQL Server
package { 'mysql-server':
  ensure => installed,
  require => [ Package['php-mysql'] ],
}

# Ensure Apache service is running and enabled
service { 'apache2':
  ensure  => running,
  enable  => true,
  require => [ Package['apache2'], Package['php'], Package['libapache2-mod-php'] ],
}

# MariaDB server package and service
package { 'mariadb-server':
  ensure => installed,
  require => [ Package['php-mysql'] ],
}

service { 'mariadb':
  ensure => running,
  enable => true,
  require => Package['mariadb-server'],
}
