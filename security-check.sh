#!/bin/bash

echo "=== SECURITY AUDIT REPORT ==="
echo ""

# 1. Check for hardcoded secrets
echo "1. Checking for hardcoded secrets..."
SECRETS=$(grep -r "NEXT_PUBLIC_\|process.env\|SECRET\|PASSWORD\|API_KEY" src --include="*.tsx" --include="*.ts" | grep -v ".next" | wc -l)
echo "   Found $SECRETS env references"

# 2. Check for SQL injection patterns
echo ""
echo "2. Checking for SQL injection patterns..."
SQL_PATTERNS=$(grep -r "query\|execute\|sql\`" src --include="*.tsx" --include="*.ts" | wc -l)
echo "   Found $SQL_PATTERNS potential SQL patterns (review manually)"

# 3. Check for XSS vulnerabilities
echo ""
echo "3. Checking for XSS vulnerabilities..."
DANGEROUSHTML=$(grep -r "dangerouslySetInnerHTML\|innerHTML" src --include="*.tsx" --include="*.ts" | wc -l)
echo "   Found $DANGEROUSHTML dangerouslySetInnerHTML patterns"

# 4. Check for missing CSRF tokens
echo ""
echo "4. Checking for CSRF protection..."
FORMS=$(grep -r "<form" src --include="*.tsx" | wc -l)
echo "   Found $FORMS forms (should validate CSRF tokens)"

# 5. Check for sensitive data in logs
echo ""
echo "5. Checking for console logs with sensitive data..."
CONSOLE_LOGS=$(grep -r "console\." src --include="*.tsx" --include="*.ts" | grep -v "node_modules" | wc -l)
echo "   Found $CONSOLE_LOGS console statements (check for sensitive data)"

# 6. Check .env file exposure
echo ""
echo "6. Checking .env file security..."
if [ -f ".env" ] || [ -f ".env.local" ]; then
    echo "   ⚠ .env file exists - ensure it's in .gitignore"
    grep -c "^.env" .gitignore && echo "   ✓ .env is in .gitignore" || echo "   ✗ .env may not be in .gitignore"
else
    echo "   ✓ No .env file in repository"
fi

# 7. Check for unsafe dependencies
echo ""
echo "7. Checking for known vulnerable packages..."
npm audit --json 2>/dev/null | jq '.metadata.vulnerabilities' || echo "   Run npm audit for details"

echo ""
echo "=== END SECURITY AUDIT ==="
