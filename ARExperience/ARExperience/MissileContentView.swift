//
//  MissileContentView.swift
//  ARExperience
//
//  Created by marco on 18/03/26.
//

import SwiftUI
import RealityKit

struct MissileContentView: View {
    var body: some View {
        RealityView { content in

            // 1. Load your 3D model
               if let model = try? await Entity(named: "Missile") {
                   
                   // 2. Scale the model (often needed)
                   model.scale = [0.003, 0.003, 0.003]
                   
                   // 3. Create anchor on horizontal plane
                   let anchor = AnchorEntity(.plane(.horizontal, classification: .any, minimumBounds: SIMD2<Float>(0.2, 0.2)))
                  
                   // 4. Attach model to anchor
                   anchor.addChild(model)
                   
                   // 5. Add to scene
                   content.add(anchor)
               }

               content.camera = .spatialTracking
           

        }
        .edgesIgnoringSafeArea(.all)
    }
}

