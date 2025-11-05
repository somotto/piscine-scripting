#!/bin/bash
cat > show-info.sh <<EOF
#!/bin/bash
cat -e <<EOL
The current directory is: \$PWD
The default paths are: \$PATH
The current user is: \$USERNAME
EOL
EOF
