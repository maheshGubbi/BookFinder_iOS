#!/bin/bash

# Build Script for BookFinder iOS App (Simulator)
# This script builds the BookFinder app for iOS Simulator

echo "Building BookFinder for iOS Simulator..."

# Navigate to the project directory
cd "$(dirname "$0")"

# Clean and build the project for simulator
xcodebuild -scheme BookFinder -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 16' clean build

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Build successful!"
    echo "The app is located at:"
    echo "~/Library/Developer/Xcode/DerivedData/BookFinder-*/Build/Products/Debug-iphonesimulator/BookFinder.app"
    echo ""
    echo "To run the app in simulator, you can:"
    echo "1. Open Xcode and run the app from there, or"
    echo "2. Use 'xcrun simctl' commands to install and launch on a simulator"
else
    echo "❌ Build failed!"
    exit 1
fi