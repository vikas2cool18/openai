#!/bin/bash

echo "🔄 Cleaning and rebuilding project for IDE..."

# Clean build
./gradlew clean

# Build project
./gradlew build

# Generate IDE files
./gradlew eclipse 2>/dev/null || echo "Eclipse plugin not available (optional)"

echo ""
echo "✅ Project rebuilt successfully!"
echo ""
echo "📋 Next steps:"
echo "1. In VS Code, press Cmd+Shift+P"
echo "2. Type: 'Java: Clean Java Language Server Workspace'"
echo "3. Click 'Reload and delete'"
echo "4. After reload, wait for 'Java: Ready' in status bar"
echo "5. Open OpenaiApplication.java and click 'Run' above main method"
echo ""
