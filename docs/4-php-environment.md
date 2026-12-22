# PHP Environment

:memo: This optional guide covers a basic local PHP and Apache setup on macOS. Follow your project’s instructions for its PHP version, dependencies and database.

## 1. Setup PHP and Apache

This guide uses [Homebrew PHP](https://formulae.brew.sh/formula/php) and macOS system [Apache](https://httpd.apache.org/). Install a database such as [MySQL](https://www.mysql.com/) separately if your project needs one. [XAMPP](https://www.apachefriends.org/) and [MAMP](https://www.mamp.info/) are alternatives with their own configuration.

Install PHP with Homebrew if you need it, then check the active version:

```bash
brew install php
php --version
```

For a quick local test without configuring Apache, run the following from your project. Replace `public` with its document root, then open `http://127.0.0.1:8000`. Stop the server with **Control–C**.

```bash
cd "$HOME/Sites/my-project"
php -S 127.0.0.1:8000 -t public
```

To execute PHP through system Apache, complete the PHP-FPM connection in [section 4](#4-connect-php-to-system-apache) as well as the virtual-host steps below. [PHP development server](https://www.php.net/manual/en/features.commandline.webserver.php)

## 2. Setup Virtual Host: Root

For handling multiple websites, you can configure a virtual host to create easy-to-remember URLs for your local PHP projects.

1. **Edit the Apache configuration file** `/etc/apache2/httpd.conf`:

    ```bash
    sudo nano /etc/apache2/httpd.conf
    ```

    - Uncomment this line:
        ```apache
        Include /private/etc/apache2/extra/httpd-vhosts.conf
        ```
    - Set the server name:
        ```apache
        ServerName userhost:80
        ```
    - Update the `User` and `Group` directives:
        ```apache
        User [username]
        Group staff
        ```

2. **Edit the virtual host configuration file** `/etc/apache2/extra/httpd-vhosts.conf` to set up a basic localhost configuration. Comment out or replace the existing example virtual hosts, then replace `[username]` below with your actual account name.

    ```bash
    sudo nano /etc/apache2/extra/httpd-vhosts.conf
    ```

    ```apache
    #
    # LOCALHOST Configuration
    #
    <Directory "/Users/[username]/Sites/">
        Options FollowSymLinks Multiviews Indexes
        AllowOverride All
        Require all granted
    </Directory>

    <VirtualHost *:80>
        ServerName localhost
        DocumentRoot "/Users/[username]/Sites/"

        ServerAdmin admin@localhost.com
        ErrorLog "/var/log/apache2/dev_error_log"
        CustomLog "/var/log/apache2/dev_access_log" common
    </VirtualHost>
    ```

    Replace both `/Users/[username]/Sites/` paths with the folder where your local websites are stored.

3. Test the configuration and restart Apache:

    ```bash
    sudo /usr/sbin/apachectl configtest  # This should return 'Syntax OK'
    sudo /usr/sbin/apachectl restart
    ```

4. Verify that `http://localhost/` displays the directories and files under your configured document root.

## 3. Setup Virtual Host: Custom Domain

Optionally, configure custom hosts for project URLs.

1. **Enable the virtual host alias module** in `/etc/apache2/httpd.conf`:
    - Uncomment the line:
        ```apache
        LoadModule vhost_alias_module libexec/apache2/mod_vhost_alias.so
        ```

2. **Edit the virtual host configuration file** `/etc/apache2/extra/httpd-vhosts.conf` to define custom hosts:

    ```apache
    <VirtualHost *:80>
        ServerName list.domain.local
        ServerAlias *.domain.local
        UseCanonicalName Off
        VirtualDocumentRoot "/Users/[username]/Sites/develop/%-3/"

        ServerAdmin admin@localhost.com
        ErrorLog "/var/log/apache2/dev_error_log"
        CustomLog "/var/log/apache2/dev_access_log" common
    </VirtualHost>
    ```

    `%-3` selects the third hostname component from the right: `project1.domain.local` maps to `Sites/develop/project1/`. See [Apache's virtual host documentation](https://httpd.apache.org/docs/2.4/mod/mod_vhost_alias.html) for other patterns.

3. **Update the `/etc/hosts` file** to list your local website URLs:

    ```bash
    sudo nano /etc/hosts
    ```

    ```plaintext
    #
    # VIRTUAL HOSTS
    #

    127.0.0.1   project1.domain.local
    ```

    :warning: Add each hostname you use. Apache's wildcard does not create wildcard entries in `/etc/hosts`.

4. Check Apache's configuration and restart it:

    ```bash
    sudo /usr/sbin/apachectl configtest  # This should return 'Syntax OK'
    sudo /usr/sbin/apachectl restart
    ```

5. Access your project in a browser by navigating to `http://project1.domain.local`. This loads the files from `/Users/[username]/Sites/develop/project1/` in the example above.

## 4. Connect PHP to system Apache

Installing PHP alone does not configure Apache to execute it. The following example connects macOS system Apache to a Homebrew PHP-FPM service.

1. Inspect the PHP installation:

    ```bash
    brew info php
    ```

2. Find the installed PHP version's pool configuration under `$(brew --prefix)/etc/php/<version>/php-fpm.d/www.conf`. Open that file and check the active `listen` setting. For this example, set it to `127.0.0.1:9000`. If the project uses another PHP formula, use that formula's configuration and service.

3. Open `/etc/apache2/httpd.conf` and enable the existing `proxy_module` and `proxy_fcgi_module` lines. Add the following handler, matching the FPM address configured above, and include `index.php` in the existing `DirectoryIndex`.

    ```apache
    <FilesMatch "\.php$">
        SetHandler "proxy:fcgi://127.0.0.1:9000"
    </FilesMatch>

    DirectoryIndex index.php index.html
    ```

    Replace the existing `DirectoryIndex` instead of creating a conflicting one. [Apache PHP-FPM handler](https://httpd.apache.org/docs/2.4/mod/mod_proxy_fcgi.html)

4. Start PHP-FPM, check the Apache configuration and restart system Apache.

    ```bash
    brew services start php
    sudo /usr/sbin/apachectl configtest
    sudo /usr/sbin/apachectl restart
    ```

5. Create a temporary `php-check.php` in the document root containing `<?php echo "PHP works";`. Open it through your local host and remove the file after checking. If PHP source is displayed, check the Apache handler and FPM service configuration.
