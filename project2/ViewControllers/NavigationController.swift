//
//  NavigationControllerViewController.swift
//  project2
//
//  Created by ilya on 6/11/25.
//

import UIKit

class NavigationController: UINavigationController {

    override func viewDidLoad() {
        super.viewDidLoad()
       setupAppearance()
    }
    
    private func setupAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.shadowColor = .separator
        navigationBar.standardAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        UINavigationBar.appearance().tintColor = .lLightGreenSea
    }
}
