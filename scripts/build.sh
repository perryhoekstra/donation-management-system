#!/bin/bash
echo "Building TypeScript..."
npm run build

if [ $? -eq 0 ]; then
    echo "Build completed successfully!"
else
    echo "Build failed!"
    exit 1
fi