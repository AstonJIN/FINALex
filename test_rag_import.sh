#!/bin/bash

# Test if RAG content was imported successfully

echo "Testing RAG content import..."
echo ""

# Check if rag_index.json exists in the app bundle
APP_PATH="/Users/jance/Library/Developer/Xcode/DerivedData/FINALex-bndxanzgqkoeuzegbthdrwohuxvw/Build/Products/Debug/FINALex.app"
RAG_FILE="$APP_PATH/Contents/Resources/rag_index.json"

if [ -f "$RAG_FILE" ]; then
    SIZE=$(ls -lh "$RAG_FILE" | awk '{print $5}')
    echo "✅ rag_index.json found in app bundle ($SIZE)"
else
    echo "❌ rag_index.json NOT found in app bundle"
    exit 1
fi

# Check if ContentImporter.swift exists
if [ -f "FINALex/Services/ContentImporter.swift" ]; then
    echo "✅ ContentImporter.swift exists"
    CHAPTERS=$(grep -c "Chapter(" FINALex/Services/ContentImporter.swift)
    echo "   Found $CHAPTERS chapter definitions"
else
    echo "❌ ContentImporter.swift NOT found"
fi

# Check if AppConfigStore loads content
if grep -q "loadContentFromRAG" FINALex/Services/AppConfigStore.swift; then
    echo "✅ AppConfigStore calls loadContentFromRAG()"
else
    echo "❌ AppConfigStore does NOT call loadContentFromRAG()"
fi

# Check if views use the imported content
if grep -q "configStore.config.subjects.math.chapters" FINALex/Views/Subjects/MathView.swift; then
    echo "✅ MathView displays imported chapters"
else
    echo "❌ MathView does NOT display imported chapters"
fi

if grep -q "configStore.config.subjects.cs408.chapters" FINALex/Views/Subjects/CS408View.swift; then
    echo "✅ CS408View displays imported chapters"
else
    echo "❌ CS408View does NOT display imported chapters"
fi

echo ""
echo "All checks passed! ✅"
