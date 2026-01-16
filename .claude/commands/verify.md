# /verify - Quick Verification Command

Run verification checks on recent changes.

## Usage
`/verify` - Verify syntax of recently modified files
`/verify [file]` - Verify specific file

## What it does
1. Find recently modified files (last 10 minutes)
2. Run syntax checks based on file type
3. Report results

## Implementation

```bash
# Find recently modified files in project
RECENT_FILES=$(find . -type f -mmin -10 -name "*.py" -o -name "*.js" -o -name "*.sh" -o -name "*.json" 2>/dev/null | head -10)

echo "=== VERIFICATION RESULTS ==="
for file in $RECENT_FILES; do
    case "$file" in
        *.py) python3 -m py_compile "$file" 2>&1 && echo "✅ $file" || echo "❌ $file" ;;
        *.js) node -c "$file" 2>&1 && echo "✅ $file" || echo "❌ $file" ;;
        *.sh) bash -n "$file" 2>&1 && echo "✅ $file" || echo "❌ $file" ;;
        *.json) jq . "$file" >/dev/null 2>&1 && echo "✅ $file" || echo "❌ $file" ;;
    esac
done
```

Based on Boris Cherny's principle: "Verification loops = 2-3x quality"
