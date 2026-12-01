# XRStatusModern Beta 1

Experimental tweak project. Initial preference is disabled for safety. It uses a heuristic that identifies status-bar views by private class names and translates their child views without scaling.

**Important:** private UIKit/SpringBoard view hierarchy differs by iOS version. This code is an experimental test build and is not validated on iPhone XR iOS 17.7.2. It may not locate the correct views or may position groups incorrectly. If it causes instability, uninstall the package in Sileo or disable it.

## Cloud build (phone only)
1. Create a GitHub repo and upload this project (all files).
2. Go to Actions and run `Build XRStatusModern Beta` (or push to main).
3. Download the workflow artifact containing the .deb after the run completes.

The package is rootless. Do not install on a device with a different jailbreak/package scheme without checking compatibility.
