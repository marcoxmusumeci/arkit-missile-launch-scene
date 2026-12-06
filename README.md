# ARKitMissileLaunchScene

| Attribute | Specification |
| :--- | :--- |
| Project Name | ARKitMissileLaunchScene |
| Primary Framework | ARKit |
| Supporting Technologies | RealityKit, SwiftUI, UIKit, USDZ assets |
| Language | Swift 5.0 |
| Target Platform | iOS/iPadOS 26.2+ on an ARKit-capable device |

## Overview
ARKitMissileLaunchScene is an AR demonstration that anchors a USDZ missile model on a detected horizontal plane and, on tap, attaches a looping fire animation and animates the missile upward. It showcases asynchronous USDZ entity loading, plane anchors, animation playback and transform animation in RealityKit.

![Figure 1](docs/preview.png)

*Figure 1.*

## Key Features
- Spatial-tracking camera configuration with a horizontal-plane AnchorEntity for the missile.
- Asynchronous loading of Missile.usdz and Fire_Animation.usdz through Entity(named:).
- First tap attaches the fire entity as a child and starts a repeating animation; subsequent taps raise the missile by 2 m over 2 seconds.
- Scaled and rotated fire effect with collision shapes enabled for the missile entity.
- Two additional alternative views retained for comparison (static missile-only scene and procedural box scene).

## Technology Stack
- ARKit for spatial-tracking camera and plane anchor setup.
- RealityKit for RealityView, Entity(named:), availableAnimations, playAnimation(_:) and move(to:relativeTo:duration:).
- SwiftUI for the declarative scene host and UIKit app delegate.
- USDZ 3D assets stored both inside the Xcode target and in a duplicate Asset_Missile folder.

## Architecture and Components
- LaunchingMissileContent — active root view implementing loading, anchoring, animation and tap-driven launch.
- MissileContentView — simplified variant that anchors the missile without the fire effect.
- ContentView — procedural gray-box anchor demo without USDZ assets.
- AppDelegate — @main entry point hosting LaunchingMissileContent.

## System Requirements
- macOS 14.0 Sonoma or later.
- Xcode 26.3 or later.
- Physical iPhone or iPad supporting ARKit plane detection.
- A clear floor area large enough to frame the launch scene.

## Getting Started
1. Navigate to the project directory: cd arkit-missile-launch-scene
2. Open the Xcode project: open "ARExperience/ARExperience.xcodeproj"
3. Select a physical device, configure signing, and build and run
4. Aim at a horizontal surface, wait for the missile to anchor, then tap to ignite and launch it

## Implementation Notes
- The two USDZ models are byte-identical duplicates in ARExperience/ and Asset_Missile/.

## Learning Outcomes
- Loading and transforming USDZ entities asynchronously in a RealityView.
- Playing looping RealityKit animations and chaining transform animations.
- Anchoring 3D content to detected horizontal planes.

## Limitations and Future Extensions
- The USDZ assets are third-party CC-BY-4.0 models (Missile by Gunnar Correa, Fire Animation by Sebastian Valla); a formal attribution file should be added before redistribution.

## Academic Credits
Application code developed as part of the Apple Foundation Program 2026 – Advanced Course at the University of Palermo. The bundled 3D models are third-party Sketchfab assets licensed CC-BY-4.0.
