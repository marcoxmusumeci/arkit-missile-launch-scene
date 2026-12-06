//
//  LaunchingMissileContent.swift
//  ARExperience
//
//  Created by marco on 18/03/26.
//

import SwiftUI
import RealityKit

struct LaunchingMissileContent: View {
    @State private var missileEntity: Entity?
    @State private var fireEntity: Entity?
    @State private var hasLaunched = false

    var body: some View {
        RealityView { content in
            
            // Entity
            if let missile = try? await Entity(named: "Missile"),
               let fire = try? await Entity(named: "Fire_Animation"){
                
                missile.scale = [0.003, 0.003, 0.003]
                fire.scale = [0.5, 0.5, 0.5]
                
                fire.position = [0, -130, 0]
                fire.orientation = simd_quatf(angle: .pi, axis: [1, 0, 0])
                
                // Anchor
                let anchor = AnchorEntity(plane: .horizontal, classification: .any, minimumBounds: [0.2, 0.2])
                anchor.addChild(missile)
                content.add(anchor)
                
                content.camera = .spatialTracking
                
                // Entity state for gesture
                missileEntity = missile
                fireEntity = fire
                
                // Add Collision to track tap
                missile.generateCollisionShapes(recursive: true)
            }
        }
        .edgesIgnoringSafeArea(.all)
        
        // Gesture SwiftUI on RealityView
        .onTapGesture {
            if let missile = missileEntity, let fire = fireEntity {
                //add fire
                   if !hasLaunched {
                       hasLaunched = true
                       missile.addChild(fire)
                       
                       if let fireAnim = fire.availableAnimations.first {
                           fire.playAnimation(fireAnim.repeat())
                       }
                   }

                var newTransform = missile.transform
                newTransform.translation += [0, 2, 0] // solo spostamento verso l'alto
                            
                missile.move(
                    to: newTransform,
                    relativeTo: missile.parent,
                    duration: 2.0
                )
            }
        
        }
    }
}
