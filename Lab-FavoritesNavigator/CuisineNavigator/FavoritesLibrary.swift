//
//  FavoritesLibrary.swift
//  CuisineNavigator
//

/// All 20 dishes of the list. The only place where the data lives.
enum FavoritesLibrary {

    static let items: [FavoriteItem] = [
        FavoriteItem(
            title: "Beshbarmak",
            subtitle: "Main course · Boiled meat & noodles",
            imageName: "beshbarmak",
            rating: 5,
            description: "Beshbarmak means \"five fingers\" because it was traditionally eaten by hand. Slow-boiled horse meat or lamb is sliced and served over wide sheets of homemade noodles. A rich onion sauce called tuzdyk is poured on top, and the broth is served separately in bowls. No celebration in Kazakhstan is complete without it."
        ),
        FavoriteItem(
            title: "Baursak",
            subtitle: "Bread · Fried dough puffs",
            imageName: "baursak",
            rating: 5,
            description: "Baursaks are small pieces of yeast or kefir dough fried in hot oil until they puff up and turn golden. They are served with tea, soups and main dishes at almost every meal. Families often fry a big batch for guests, weddings and holidays. Their smell is said to bring good luck to a home."
        ),
        FavoriteItem(
            title: "Kazy",
            subtitle: "Cold cut · Horse-meat sausage",
            imageName: "kazy",
            rating: 4,
            description: "Kazy is a sausage made from horse rib meat and fat stuffed into a natural casing with garlic and spices. It is boiled or dried and then sliced into thin rounds that show a ring of white fat. Kazy is a delicacy prepared mostly for winter and for special occasions. It is often served as part of beshbarmak or as a cold starter."
        ),
        FavoriteItem(
            title: "Manty",
            subtitle: "Main course · Steamed dumplings",
            imageName: "manty",
            rating: 5,
            description: "Manty are large dumplings filled with finely chopped meat, onion and sometimes pumpkin. They are cooked in a special multi-level steamer called a mantovarka. The thin dough keeps the juicy filling inside, so you eat them carefully by hand. Manty are usually served with sour cream, chili sauce or vinegar."
        ),
        FavoriteItem(
            title: "Plov",
            subtitle: "Main course · Rice with lamb & carrots",
            imageName: "plov",
            rating: 4,
            description: "Plov is a rice dish cooked in a heavy cast-iron pot called a kazan. Lamb and onions are fried first, then yellow carrots, cumin and barberries are added. The rice steams on top of the meat and absorbs all the flavor. A whole head of garlic is buried inside and served on top as a decoration."
        ),
        FavoriteItem(
            title: "Kuyrdak",
            subtitle: "Main course · Fried liver, heart & kidneys",
            imageName: "kuyrdak",
            rating: 4,
            description: "Kuyrdak is made from fresh liver, heart, kidneys and lungs fried in a kazan. Onions and potatoes are added at the end, and the dish is seasoned simply with salt and pepper. It is traditionally cooked on the same day an animal is slaughtered, so the meat is as fresh as possible. Kuyrdak is rich, filling and loved in winter."
        ),
        FavoriteItem(
            title: "Lagman",
            subtitle: "Noodles · Hand-pulled noodles",
            imageName: "lagman",
            rating: 4,
            description: "Lagman came to Kazakhstan with the Uyghur cuisine and quickly became a favorite. The cook stretches the dough by hand into long, springy noodles. They are topped with a thick stew of beef, bell peppers, green beans, tomatoes and garlic. Lagman can be served as a soup or as a dry fried version called guiru lagman."
        ),
        FavoriteItem(
            title: "Samsa",
            subtitle: "Pastry · Tandyr-baked pastry",
            imageName: "samsa",
            rating: 5,
            description: "Samsa is a crispy pastry filled with chopped lamb, fat and onion. The triangles are stuck to the hot walls of a clay oven called a tandyr and bake in minutes. The top is brushed with egg and sprinkled with sesame seeds. Street vendors sell samsa fresh and hot all over the country."
        ),
        FavoriteItem(
            title: "Kurt",
            subtitle: "Snack · Dried salty cheese balls",
            imageName: "kurt",
            rating: 3,
            description: "Kurt is made by straining sour milk, salting the curd and rolling it into small balls. The balls are dried in the sun and wind until they become very hard. Nomads carried kurt on long journeys because it does not spoil for months. Today it is a popular salty snack, often dissolved in soups as well."
        ),
        FavoriteItem(
            title: "Kumys",
            subtitle: "Drink · Fermented mare's milk",
            imageName: "kumys",
            rating: 3,
            description: "Kumys is mare's milk fermented in a leather bag called a saba or in wooden barrels. It is slightly sour, a little fizzy and contains a small amount of alcohol. Kazakhs have drunk kumys for centuries, especially in the summer months. Many people believe it strengthens the immune system and helps with digestion."
        ),
        FavoriteItem(
            title: "Shubat",
            subtitle: "Drink · Fermented camel milk",
            imageName: "shubat",
            rating: 3,
            description: "Shubat is fermented camel milk, thicker and creamier than kumys. It is especially popular in the southern regions where camels are raised. Shubat is rich in vitamin C and was an important part of the nomadic diet. It is usually served cold in a traditional bowl called a kese."
        ),
        FavoriteItem(
            title: "Shelpek",
            subtitle: "Bread · Thin fried flatbread",
            imageName: "shelpek",
            rating: 4,
            description: "Shelpek is a thin, round flatbread made from simple dough and fried in oil. Families traditionally cook seven shelpeks on Thursday evenings or Fridays to honor their ancestors. The smell of frying shelpek is believed to reach the spirits of the departed. It is soft, slightly crispy at the edges and perfect with tea."
        ),
        FavoriteItem(
            title: "Sorpa",
            subtitle: "Soup · Rich meat broth",
            imageName: "sorpa",
            rating: 4,
            description: "Sorpa is the strong broth left after boiling meat for beshbarmak. It is served in bowls after the main course to warm up and help digestion. Many people dissolve a piece of kurt in it to make it salty and sour. A bowl of hot sorpa is considered the best cure for a cold."
        ),
        FavoriteItem(
            title: "Chak-chak",
            subtitle: "Dessert · Honey-glazed dough",
            imageName: "chakchak",
            rating: 5,
            description: "Chak-chak is made from small pieces of fried dough mixed with hot honey syrup. The mixture is shaped into a mound or a pyramid and left to set. It is a must-have dessert at weddings and is often given as a gift. Chak-chak is crunchy, sticky and goes perfectly with black tea."
        ),
        FavoriteItem(
            title: "Zhent",
            subtitle: "Dessert · Millet, butter & honey",
            imageName: "zhent",
            rating: 3,
            description: "Zhent is one of the oldest Kazakh desserts. Roasted and ground millet called talkan is mixed with butter, sugar or honey and soft cheese. Raisins and nuts are added, and the mixture is pressed and cut into squares. Zhent is very nutritious and was taken on long trips across the steppe."
        ),
        FavoriteItem(
            title: "Irimshik",
            subtitle: "Snack · Baked curd cheese",
            imageName: "irimshik",
            rating: 3,
            description: "Irimshik is made by slowly heating milk with a starter until it turns into curd. The curd is cooked for a long time until it becomes sweet, crumbly and orange in color. It is then dried in small pieces and eaten as a snack. Children love it because it tastes almost like candy."
        ),
        FavoriteItem(
            title: "Naryn",
            subtitle: "Main course · Noodles with horse meat",
            imageName: "naryn",
            rating: 4,
            description: "Naryn is close to beshbarmak, but the noodles are cut into very thin strips. Boiled horse meat, kazy and onion are sliced just as finely and mixed with the noodles. It is served cold or warm with a bowl of hot broth on the side. Naryn is especially popular in the south of Kazakhstan."
        ),
        FavoriteItem(
            title: "Kespe",
            subtitle: "Soup · Homemade noodle soup",
            imageName: "kespe",
            rating: 4,
            description: "Kespe is a simple soup with long homemade noodles cut by hand. The noodles are cooked in meat broth with potatoes, carrots and herbs. It is a typical everyday family dish, warm and filling. Kespe is often cooked for guests who arrive late in the evening."
        ),
        FavoriteItem(
            title: "Tandyr nan",
            subtitle: "Bread · Clay-oven bread",
            imageName: "tandyrnan",
            rating: 5,
            description: "Tandyr nan is a round bread baked on the inner walls of a clay oven. Before baking, the center is pressed with a special stamp that creates a pattern and keeps it thin. The rim stays tall and fluffy, while the bottom is crispy. Bread is sacred in Kazakh culture, and it is never placed upside down or thrown away."
        ),
        FavoriteItem(
            title: "Kazakh tea",
            subtitle: "Drink · Black tea with milk",
            imageName: "shai",
            rating: 5,
            description: "Tea is the heart of every Kazakh dastarkhan. Strong black tea is poured into small bowls called kese and mixed with hot milk or cream. The host fills each bowl only halfway, so the tea stays hot and the guest is served again and again. Turning your bowl upside down or covering it with your hand means you have had enough."
        )
    ]
}
