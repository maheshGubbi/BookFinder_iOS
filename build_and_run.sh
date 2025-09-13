#!/bin/bash

# Build and Run Script for BookFinder iOS App (Simulator)
# This script builds and runs the BookFinder app in iOS Simulator

echo "Building and Running BookFinder for iOS Simulator..."

# Navigate to the project directory
cd "$(dirname "$0")"

# Boot the simulator if it's not already running
echo "Ensuring simulator is running..."
xcrun simctl boot "iPhone 16" 2>/dev/null || true

# Clean and build the project for simulator
echo "Building the project..."
xcodebuild -scheme BookFinder -configuration Debug -destination 'platform=iOS Simulator,name=iPhone 16' clean build

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Build successful!"
    
    # Get the path to the built app
    APP_PATH=$(find ~/Library/Developer/Xcode/DerivedData -name "BookFinder.app" -type d | grep "Debug-iphonesimulator" | head -n 1)
    
    if [ -n "$APP_PATH" ]; then
        echo "Installing app to simulator..."
        # Install the app to the simulator
        xcrun simctl install booted "$APP_PATH"
        
        # Launch the app
        echo "Launching the app..."
        xcrun simctl launch booted com.maheshgubbi.BookFinder
        
        echo "✅ App installed and launched successfully!"
        echo "You can also manually open the simulator with:"
        echo "open -a Simulator"
    else
        echo "⚠️  Could not find the built app. You can still run from Xcode."
    fi
else
    echo "❌ Build failed!"
    exit 1
fi