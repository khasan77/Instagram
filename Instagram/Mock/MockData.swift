//
//  MockData.swift
//  Instagram
//
//  Created by Хасан Магомедов on 15.05.2026.
//

struct MockData {

    static let posts: [Post] = [
        Post(
            id: "mock_post_1",
            user: User(username: "khasan_dev", avatarName: "avatar_1"),
            imageName: "post_1",
            likesCount: 1_204,
            caption: "Лучший закат этого лета 🌅",
            timeAgo: "2 часа назад"
        ),
        Post(
            id: "mock_post_2",
            user: User(username: "anna.photo", avatarName: "avatar_2"),
            imageName: "post_2",
            likesCount: 843,
            caption: "Новый проект в работе 💻",
            timeAgo: "5 часов назад"
        ),
        Post(
            id: "mock_post_3",
            user: User(username: "travel.everyday", avatarName: "avatar_3"),
            imageName: "post_3",
            likesCount: 3_561,
            caption: "Стамбул никогда не разочаровывает ✈️",
            timeAgo: "1 день назад"
        ),
        Post(
            id: "mock_post_4",
            user: User(username: "foodie_life", avatarName: "avatar_4"),
            imageName: "post_4",
            likesCount: 217,
            caption: "Домашняя паста — топ 🍝",
            timeAgo: "2 дня назад"
        ),
        Post(
            id: "mock_post_5",
            user: User(username: "misha.runs", avatarName: "avatar_5"),
            imageName: "post_5",
            likesCount: 590,
            caption: "10 км — личный рекорд 🏃",
            timeAgo: "3 дня назад"
        )
    ]

    static let conversations: [Conversation] = [
        Conversation(
            user: User(username: "anna.photo", avatarName: "avatar_2"),
            lastMessage: "Отличная работа! 🔥",
            timeAgo: "2 мин",
            isRead: false
        ),
        Conversation(
            user: User(username: "travel.everyday", avatarName: "avatar_3"),
            lastMessage: "Когда летишь?",
            timeAgo: "15 мин",
            isRead: true
        ),
        Conversation(
            user: User(username: "khasan_dev", avatarName: "avatar_1"),
            lastMessage: "Скинь ссылку на репо",
            timeAgo: "1 ч",
            isRead: true
        ),
        Conversation(
            user: User(username: "foodie_life", avatarName: "avatar_4"),
            lastMessage: "Рецепт скинешь?",
            timeAgo: "3 ч",
            isRead: false
        ),
        Conversation(
            user: User(username: "misha.runs", avatarName: "avatar_5"),
            lastMessage: "Бежим завтра в 7?",
            timeAgo: "вчера",
            isRead: true
        )
    ]

    static let comments: [Comment] = [
        Comment(
            id: "mock_comment_1",
            user: User(username: "anna.photo", avatarName: "avatar_2"),
            text: "Очень круто! 🔥",
            timeAgo: "1 ч"
        ),
        Comment(
            id: "mock_comment_2",
            user: User(username: "travel.everyday", avatarName: "avatar_3"),
            text: "Где это снято? Хочу туда 😍",
            timeAgo: "2 ч"
        ),
        Comment(
            id: "mock_comment_3",
            user: User(username: "foodie_life", avatarName: "avatar_4"),
            text: "Потрясающий кадр, как всегда на высоте 👏",
            timeAgo: "3 ч"
        ),
        Comment(
            id: "mock_comment_4",
            user: User(username: "misha.runs", avatarName: "avatar_5"),
            text: "Огонь контент, продолжай в том же духе!",
            timeAgo: "5 ч"
        ),
        Comment(
            id: "mock_comment_5",
            user: User(username: "khasan_dev", avatarName: "avatar_1"),
            text: "Лайк однозначно 👍",
            timeAgo: "вчера"
        )
    ]
}
