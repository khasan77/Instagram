//
//  ProfileView.swift
//  Instagram
//
//  Created by Хасан Магомедов on 04.05.2026.
//

import UIKit

final class ProfileView: UIView {

    let profileHeaderView = ProfileHeaderView()

    // Область под шапкой: сюда встраивается `ProfileContainerViewController` (сегмент + дочерние экраны).
    let tabHostView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemBackground
        return view
    }()

    init() {
        super.init(frame: .zero)

        backgroundColor = .systemBackground
        profileHeaderView.translatesAutoresizingMaskIntoConstraints = false
        
        setupProfileHeaderViewLayout()
        setupTabHostViewLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupProfileHeaderViewLayout() {
        addSubview(profileHeaderView)
        
        profileHeaderView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor).isActive = true
        profileHeaderView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        profileHeaderView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        profileHeaderView.heightAnchor.constraint(equalToConstant: 210).isActive = true
    }
    
    private func setupTabHostViewLayout() {
        addSubview(tabHostView)
        
        tabHostView.topAnchor.constraint(equalTo: profileHeaderView.bottomAnchor).isActive = true
        tabHostView.leadingAnchor.constraint(equalTo: leadingAnchor).isActive = true
        tabHostView.trailingAnchor.constraint(equalTo: trailingAnchor).isActive = true
        tabHostView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
    }
}
