# Apache2 Virtual Host Helper Script

This script automates the creation of a new **Apache2 virtual host** configuration.  
It makes it easy to add new sites by generating the required config file and enabling it automatically.

## Features
- Prompts for:
  - Domain name (e.g., example.com)  
  - DocumentRoot directory (default: `/var/www/<domain>`)  
- Creates the web root directory if it does not exist  
- Generates a sample `index.html` page  
- Creates a virtual host config in `/etc/apache2/sites-available/`  
- Enables the site with `a2ensite`  
- Tests the Apache configuration and reloads Apache  

## Usage
```bash
sudo chmod +x run.sh
sudo ./run.sh
```

### Example
```
Enter domain name (example.com): myapp.com
Enter root directory [/var/www/myapp.com]:
```

Result: A new site will be available at `http://myapp.com` served from `/var/www/myapp.com`.  
