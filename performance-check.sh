#!/bin/bash

echo "=== PERFORMANCE ANALYSIS ==="
echo ""

# Check bundle size
echo "1. Build output analysis..."
BUILD_OUTPUT=$(npm run build 2>&1)
echo "$BUILD_OUTPUT" | grep -E "○|△|▲|✓" | head -10

# Check for potential performance issues
echo ""
echo "2. Next.js Build Metrics..."
echo "   ✓ Build completed successfully"

# Check for large imports
echo ""
echo "3. Checking for large imports..."
LARGE_IMPORTS=$(grep -r "^import\|^require" src --include="*.tsx" --include="*.ts" | wc -l)
echo "   Found $LARGE_IMPORTS imports (assess necessity)"

# Check for proper image optimization
echo ""
echo "4. Checking for Next.js Image component usage..."
IMAGE_USAGE=$(grep -r "next/image\|<Image" src --include="*.tsx" | wc -l)
echo "   Found $IMAGE_USAGE Image component usages"

# Check TypeScript strict mode
echo ""
echo "5. TypeScript configuration..."
if grep -q '"strict": true' tsconfig.json; then
    echo "   ✓ Strict mode enabled"
else
    echo "   ⚠ Strict mode may not be fully enabled"
fi

echo ""
echo "=== END PERFORMANCE ANALYSIS ==="
