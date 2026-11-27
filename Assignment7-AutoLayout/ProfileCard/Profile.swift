//
//  Profile.swift
//  ProfileCard
//

/// Data shown on the profile screen.
struct Profile {
    let name: String
    let handle: String
    let city: String
    let posts: Int
    let followers: Int
    let following: Int
    let about: String
    let avatarImageName: String
}

extension Profile {

    /// The long-name test profile from the assignment.
    static let sample = Profile(
        name: "Maximilian Alexander von Habsburg",
        handle: "max.habsburg",
        city: "Almaty",
        posts: 248,
        followers: 12_480,
        following: 312,
        about: "iOS student at KBTU who loves clean layouts and strong coffee. "
            + "I build small UIKit apps to learn how Auto Layout really works: constraints, priorities, "
            + "compression resistance and content hugging. On weekends I hike around Big Almaty Lake, "
            + "take photos of the mountains and try to cook the perfect beshbarmak. "
            + "Ask me anything about Interface Builder — or about the best places to eat in Almaty.",
        avatarImageName: "avatar"
    )
}
