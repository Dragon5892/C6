{ pkgs }: {
  deps = [
    pkgs.php82
    pkgs.php82Packages.composer
    pkgs.mysql80
    pkgs.nodejs-18_x
    pkgs.npm-9_x
    pkgs.apache
    pkgs.phpExtensions.pdo
    pkgs.phpExtensions.pdo_mysql
    pkgs.phpExtensions.curl
    pkgs.phpExtensions.json
    pkgs.phpExtensions.fileinfo
    pkgs.phpExtensions.zip
    pkgs.phpExtensions.gd
    pkgs.phpExtensions.mbstring
    pkgs.phpExtensions.xml
  ];

  env = {
    PHP_INI_SCAN_DIR = "${pkgs.php82}/etc/php.d/:${pkgs.php82}/lib/php.ini";
    LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath [
      pkgs.libiconv
    ];
  };
}