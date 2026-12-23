#!/bin/bash

# Set colors for better output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Setting file permissions in current directory: $(pwd)${NC}"
echo ""

# Set file permissions (644)
echo -e "${YELLOW}Setting file permissions to 644...${NC}"
find . -type f -exec chmod 644 {} +
echo "✓ Files done"

# Set directory permissions (755)
echo -e "${YELLOW}Setting directory permissions to 755...${NC}"
find . -type d -exec chmod 755 {} +
echo "✓ Directories done"

echo ""
echo -e "${GREEN}Permissions have been set successfully!${NC}"
echo ""

# Prompt for ownership change
read -p "Do you want to change ownership? (y/n): " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    read -p "Enter username: " username
    read -p "Enter group (optional, press Enter to skip): " group
    
    if [[ -n "$group" ]]; then
        echo -e "${YELLOW}Changing ownership to $username:$group...${NC}"
        sudo chown -R "$username":"$group" .
        echo -e "${GREEN}✓ Ownership changed to $username:$group${NC}"
    else
        echo -e "${YELLOW}Changing ownership to $username...${NC}"
        sudo chown -R "$username" .
        echo -e "${GREEN}✓ Ownership changed to $username${NC}"
    fi
else
    echo "Skipping ownership change."
fi

echo ""
echo -e "${GREEN}All done!${NC}"

exit 0
