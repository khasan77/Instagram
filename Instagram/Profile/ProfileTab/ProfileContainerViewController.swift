//
//  ProfileContainerViewController.swift
//  Instagram
//
//  Created by Хасан Магомедов on 13.05.2026.
//

import UIKit

private enum Tab: Int {
    case posts = 0
    case reels = 1
    case tags = 2
}

final class ProfileContainerViewController: UIViewController {

    private let postsViewController = ProfilePostsViewController()
    private let reelsViewController = ProfileReelsViewController()
    private let tagsViewController = ProfileTagsViewController()

    private let segmentedControl: UISegmentedControl = {
        let control = UISegmentedControl(items: ["Posts", "Reels", "Tags"])
        control.selectedSegmentIndex = 0
        control.translatesAutoresizingMaskIntoConstraints = false
        return control
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        segmentedControl.addTarget(self, action: #selector(segmentChanged), for: .valueChanged)
        setupSegmentedControlLayout()

        embed(postsViewController)
        embed(reelsViewController)
        embed(tagsViewController)

        showTab(.posts)
    }

    @objc
    private func segmentChanged() {
        guard let tab = Tab(rawValue: segmentedControl.selectedSegmentIndex) else { return }
        showTab(tab)
    }

    private func showTab(_ tab: Tab) {
        postsViewController.view.isHidden = tab != .posts
        reelsViewController.view.isHidden = tab != .reels
        tagsViewController.view.isHidden = tab != .tags
    }
    
    private func setupSegmentedControlLayout() {
        view.addSubview(segmentedControl)
        
        segmentedControl.topAnchor.constraint(equalTo: view.topAnchor, constant: 8).isActive = true
        segmentedControl.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16).isActive = true
        segmentedControl.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16).isActive = true
    }

    private func embed(_ child: UIViewController) {
        addChild(child)
        view.addSubview(child.view)
        child.view.translatesAutoresizingMaskIntoConstraints = false
        
        child.view.topAnchor.constraint(equalTo: segmentedControl.bottomAnchor, constant: 8).isActive = true
        child.view.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        child.view.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        child.view.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
        
        child.didMove(toParent: self)
    }
}
