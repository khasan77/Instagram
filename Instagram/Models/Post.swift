//
//  Post.swift
//  Instagram
//
//  Created by Хасан Магомедов on 15.05.2026.
//

import UIKit

struct Post {
    let id: String
    let userId: String
    let user: User
    let imageName: String
    let image: UIImage?
    let imageUrl: String
    var likesCount: Int
    var isLiked: Bool = false
    var commentsCount: Int
    let caption: String
    let timeAgo: String

    init(
        id: String = UUID().uuidString,
        userId: String = "",
        user: User,
        imageName: String = "",
        image: UIImage? = nil,
        imageUrl: String = "",
        likesCount: Int,
        commentsCount: Int = 0,
        caption: String,
        timeAgo: String
    ) {
        self.id = id
        self.userId = userId
        self.user = user
        self.imageName = imageName
        self.image = image
        self.imageUrl = imageUrl
        self.likesCount = likesCount
        self.commentsCount = commentsCount
        self.caption = caption
        self.timeAgo = timeAgo
    }
}
