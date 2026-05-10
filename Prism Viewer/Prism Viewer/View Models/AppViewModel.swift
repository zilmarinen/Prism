//
//  AppViewModel.swift
//  Prism Viewer
//
//  Created by Zack Brown on 08/05/2026.
//

import Alluvium
import Bivouac
import Combine
import Deltille
import Euclid
import Foundation
import SceneKit
import SwiftUI

@MainActor
internal class AppViewModel: ObservableObject {
    
    internal let scene = SCNScene()
    
    internal let gridColor: NSColor = .grid
    internal let gridAlternateColor: NSColor = .gridAlternate
    
    internal let model = SCNNode()
    internal let wireframe = SCNNode()
    internal let surface = SCNNode()
    
    internal init() {
        
        updateScene()
        
        scene.rootNode.addChildNode(model)
        scene.rootNode.addChildNode(surface)
        
        model.addChildNode(wireframe)
    }
}

extension AppViewModel {
    
    private func updateScene() {
        
        updateModel()
        
        updateSurface()
    }
    
    private func updateModel() {
        
        let mesh = Mesh.empty
        
        model.geometry = .init(mesh)
        wireframe.geometry = .init(wireframe: mesh)
    }
    
    private func updateSurface() {
        
        var mesh = Mesh.empty
        
        for tile in Triangle.zero.perimeter {
            
            let color = tile.isPointy ? gridColor : gridAlternateColor
            
            guard let surface = Mesh.surface(tile.vertices.position(.tile),
                                             .init(color)) else { continue }
            
            mesh = mesh.merge(surface)
        }
        
        surface.geometry = .init(mesh)
    }
}
