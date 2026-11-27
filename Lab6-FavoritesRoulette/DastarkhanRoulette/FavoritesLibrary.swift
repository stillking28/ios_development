//
//  FavoritesLibrary.swift
//  DastarkhanRoulette
//

/// My 10 favorite dishes of the Kazakh dastarkhan. The only place where the data lives.
enum FavoritesLibrary {

    static let all: [Favorite] = [
        Favorite(
            title: "Beshbarmak",
            description: "The national dish: tender horse meat or lamb over wide homemade noodles with onion sauce.",
            imageName: "beshbarmak"
        ),
        Favorite(
            title: "Baursak",
            description: "Golden, airy dough puffs fried in oil. Always on the dastarkhan, always the first to disappear.",
            imageName: "baursak"
        ),
        Favorite(
            title: "Kazy",
            description: "A festive horse-meat sausage made from rib meat and fat, sliced thin and served cold.",
            imageName: "kazy"
        ),
        Favorite(
            title: "Manty",
            description: "Big steamed dumplings filled with chopped lamb, onion and pumpkin, served with sour cream.",
            imageName: "manty"
        ),
        Favorite(
            title: "Plov",
            description: "Rice cooked in a kazan with lamb, sweet yellow carrots, cumin and a whole head of garlic.",
            imageName: "plov"
        ),
        Favorite(
            title: "Samsa",
            description: "Flaky triangle pastries with juicy lamb and onion, baked on the walls of a clay tandyr.",
            imageName: "samsa"
        ),
        Favorite(
            title: "Chak-chak",
            description: "Crispy little sticks of fried dough glued together with hot honey into a sweet mound.",
            imageName: "chakchak"
        ),
        Favorite(
            title: "Kumys",
            description: "Fizzy, slightly sour fermented mare's milk. Refreshing in summer and believed to be healing.",
            imageName: "kumys"
        ),
        Favorite(
            title: "Tandyr nan",
            description: "A round loaf baked on the walls of a tandyr, with a thin stamped center and a fluffy rim.",
            imageName: "tandyrnan"
        ),
        Favorite(
            title: "Kazakh tea",
            description: "Strong black tea with milk, served in small bowls and refilled endlessly for guests.",
            imageName: "shai"
        )
    ]
}
