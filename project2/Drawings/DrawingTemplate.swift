//
//  DrawingTemplate.swift
//  project2
//
//  Created by ilya on 19/11/25.
//

import Foundation
import UIKit

protocol DrawingTemplate {
    var name: String { get }
    var paths: [CGPath] { get }
}

