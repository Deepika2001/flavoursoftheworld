import SwiftUI

@main
struct FlavoursOfHomeApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
    }
}

struct MainTabView: View {
    var body: some View {
        TabView {
            ContentView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }
                .tag(1)
            
            FavoritesView()
                .tabItem {
                    Image(systemName: "heart.fill")
                    Text("Favorites")
                }
                .tag(2)
            
            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
                .tag(3)
        }
        .accentColor(.red)
        .background(Color(red: 0.4, green: 0.25, blue: 0.1))
    }
}

struct ContentView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    VStack {
                        Text("Flavours of home")
                            .font(.largeTitle)
                            .fontWeight(.light)
                            .foregroundColor(.white)
                            .padding(.top, 20)
                        
                        // Decorative line
                        Image(systemName: "wave.3.right")
                            .foregroundColor(Color(red: 0.8, green: 0.6, blue: 0.4))
                            .font(.title2)
                    }
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 0.4, green: 0.25, blue: 0.1))
                    
                    // Categories Section
                    VStack(alignment: .leading, spacing: 20) {
                        HStack {
                            Text("Category")
                                .font(.title2)
                                .fontWeight(.light)
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        
                        // Category Grid
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 15),
                            GridItem(.flexible(), spacing: 15)
                        ], spacing: 15) {
                            CategoryCard(title: "Breakfast", imageName: "breakfast")
                            CategoryCard(title: "Lunch", imageName: "lunch")
                            CategoryCard(title: "Dinner", imageName: "dinner")
            CategoryCard(title: "Desert", imageName: "desert")
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.vertical, 30)
                    .background(Color(red: 0.6, green: 0.4, blue: 0.25))
                    
                    // Featured Dish Section
                    VStack(alignment: .leading, spacing: 20) {
                        HStack {
                            Text("Featured Dish")
                                .font(.title2)
                                .fontWeight(.light)
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        
                        // Featured Pizza Card
                        FeaturedDishCard()
                            .padding(.horizontal, 20)
                    }
                    .padding(.vertical, 30)
                    .background(Color(red: 0.4, green: 0.25, blue: 0.1))
                    .padding(.bottom, 20)
                }
            }
            .ignoresSafeArea()
        }
    }
}

struct CategoryCard: View {
    let title: String
    let imageName: String
    
    var body: some View {
        Button(action: {
            // Handle category selection
            print("\(title) selected")
        }) {
            NavigationLink(destination: CategoryDetailView(category: title)) {
                VStack(spacing: 8) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(red: 0.8, green: 0.6, blue: 0.4))
                        .frame(height: 120)
                        .overlay(
                            // Food image with fallback to system icon
                            Group {
                                if let uiImage = UIImage(named: imageName) {
                                    Image(uiImage: uiImage)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 100, height: 100)
                                        .clipped()
                                        .cornerRadius(8)
                                } else {
                                    Image(systemName: getSystemImageName(for: title))
                                        .font(.system(size: 40))
                                        .foregroundColor(.white)
                                }
                            }
                        )
                    
                    Text(title)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func getSystemImageName(for category: String) -> String {
        switch category {
        case "Breakfast": return "sun.rise"
        case "Lunch": return "sun.max"
        case "Dinner": return "moon.stars"
        case "Desert": return "heart"
        default: return "fork.knife"
        }
    }
}

struct FeaturedDishCard: View {
    var body: some View {
        VStack(spacing: 0) {
            // Title and buttons row
            HStack {
                Text("Neapolitan-style Pizza")
                    .font(.title3)
                    .fontWeight(.light)
                    .foregroundColor(.white)
                Spacer()
                
                Button(action: {
                    // Handle recipe button
                    print("Recipe button tapped")
                }) {
                    Text("Recipe")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(Color(red: 0.4, green: 0.25, blue: 0.1))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color(red: 0.9, green: 0.8, blue: 0.6))
                        .cornerRadius(20)
                }
                
                Button(action: {
                    // Handle heart button
                    print("Heart button tapped")
                }) {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.red)
                        .frame(width: 36, height: 36)
                        .background(Color.white)
                        .clipShape(Circle())
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            
            // Content
            HStack(alignment: .top, spacing: 15) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("In the heart of Naples, Signora made pizzas in her tiny oven. She created the perfect Neapolitan pizza—simple, warm, and full of love.")
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .lineLimit(nil)
                    
                    Text("\"Because happiness in Naples is round, hot, and shared.\"")
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .lineLimit(nil)
                }
                
                // Pizza image
                Button(action: {
                    // Handle pizza image tap
                    print("Pizza image tapped")
                }) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(red: 0.8, green: 0.6, blue: 0.4))
                        .frame(width: 120, height: 120)
                        .overlay(
                            Group {
                                if let uiImage = UIImage(named: "pizza") {
                                    Image(uiImage: uiImage)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 110, height: 110)
                                        .clipped()
                                        .cornerRadius(8)
                                } else {
                                    VStack {
                                        Image(systemName: "circle")
                                            .font(.system(size: 40))
                                            .foregroundColor(.white)
                                        Text("Pizza")
                                            .font(.caption)
                                            .foregroundColor(.white)
                                    }
                                }
                            }
                        )
                }
                .buttonStyle(PlainButtonStyle())
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 15)
        }
        .background(Color(red: 0.7, green: 0.5, blue: 0.3))
        .cornerRadius(16)
    }
}

// Recipe Model
struct Recipe {
    let id = UUID()
    let name: String
    let description: String
    let prepTime: String
    let difficulty: String
    let ingredients: [String]
    let instructions: [String]
    let imageName: String
}

// Sample Data
struct RecipeData {
    static let breakfastRecipes = [
        Recipe(
            name: "Classic Pancakes",
            description: "Fluffy, golden pancakes perfect for a weekend morning",
            prepTime: "15 min",
            difficulty: "Easy",
            ingredients: ["2 cups flour", "2 tbsp sugar", "2 tsp baking powder", "1 tsp salt", "2 eggs", "1½ cups milk", "4 tbsp melted butter"],
            instructions: ["Mix dry ingredients in a bowl", "Whisk wet ingredients separately", "Combine wet and dry ingredients", "Cook on griddle until golden"],
            imageName: "pancakes"
        ),
        Recipe(
            name: "Avocado Toast",
            description: "Creamy avocado on crispy sourdough with a poached egg",
            prepTime: "10 min",
            difficulty: "Easy",
            ingredients: ["2 slices sourdough bread", "1 ripe avocado", "2 eggs", "Salt and pepper", "Lemon juice", "Red pepper flakes"],
            instructions: ["Toast bread until golden", "Mash avocado with lemon and seasoning", "Poach eggs in simmering water", "Assemble and serve"],
            imageName: "avocado_toast"
        ),
        Recipe(
            name: "French Toast",
            description: "Golden, custardy French toast with cinnamon and vanilla",
            prepTime: "20 min",
            difficulty: "Medium",
            ingredients: ["4 thick bread slices", "3 eggs", "½ cup milk", "1 tsp vanilla", "½ tsp cinnamon", "Butter for cooking", "Maple syrup"],
            instructions: ["Whisk eggs, milk, vanilla, and cinnamon", "Dip bread in egg mixture", "Cook in buttered pan until golden", "Serve with maple syrup"],
            imageName: "french_toast"
        ),
        Recipe(
            name: "Breakfast Smoothie Bowl",
            description: "Nutritious smoothie bowl topped with fresh fruits and granola",
            prepTime: "5 min",
            difficulty: "Easy",
            ingredients: ["1 frozen banana", "½ cup berries", "½ cup yogurt", "1 tbsp honey", "Granola", "Fresh fruits for topping"],
            instructions: ["Blend frozen fruits with yogurt", "Pour into bowl", "Top with granola and fresh fruits", "Drizzle with honey"],
            imageName: "smoothie_bowl"
        )
    ]
    
    static let lunchRecipes = [
        Recipe(
            name: "Caesar Salad",
            description: "Classic Caesar salad with crispy croutons and parmesan",
            prepTime: "15 min",
            difficulty: "Easy",
            ingredients: ["Romaine lettuce", "Caesar dressing", "Croutons", "Parmesan cheese", "Lemon", "Black pepper"],
            instructions: ["Wash and chop lettuce", "Toss with dressing", "Add croutons and cheese", "Serve immediately"],
            imageName: "caesar_salad"
        ),
        Recipe(
            name: "Grilled Chicken Sandwich",
            description: "Juicy grilled chicken with fresh vegetables on ciabatta",
            prepTime: "25 min",
            difficulty: "Medium",
            ingredients: ["Chicken breast", "Ciabatta bread", "Lettuce", "Tomato", "Onion", "Mayo", "Seasoning"],
            instructions: ["Season and grill chicken", "Toast bread lightly", "Assemble with vegetables", "Serve hot"],
            imageName: "chicken_sandwich"
        )
    ]
    
    static let dinnerRecipes = [
        Recipe(
            name: "Spaghetti Carbonara",
            description: "Creamy pasta with pancetta and parmesan cheese",
            prepTime: "30 min",
            difficulty: "Medium",
            ingredients: ["400g spaghetti", "200g pancetta", "4 eggs", "100g parmesan", "Black pepper", "Salt"],
            instructions: ["Cook pasta al dente", "Fry pancetta until crispy", "Mix eggs with cheese", "Combine all ingredients off heat"],
            imageName: "carbonara"
        ),
        Recipe(
            name: "Grilled Salmon",
            description: "Perfectly grilled salmon with herbs and lemon",
            prepTime: "20 min",
            difficulty: "Medium",
            ingredients: ["Salmon fillets", "Lemon", "Olive oil", "Fresh herbs", "Salt", "Pepper", "Garlic"],
            instructions: ["Marinate salmon with herbs", "Preheat grill to medium", "Grill 4-5 minutes per side", "Serve with lemon"],
            imageName: "grilled_salmon"
        )
    ]
    
    static let desertRecipes = [
        Recipe(
            name: "Chocolate Lava Cake",
            description: "Rich chocolate cake with molten center",
            prepTime: "25 min",
            difficulty: "Hard",
            ingredients: ["Dark chocolate", "Butter", "Eggs", "Sugar", "Flour", "Vanilla", "Cocoa powder"],
            instructions: ["Melt chocolate and butter", "Whisk eggs and sugar", "Fold in flour and chocolate", "Bake until edges are firm"],
            imageName: "lava_cake"
        ),
        Recipe(
            name: "Tiramisu",
            description: "Classic Italian dessert with coffee and mascarpone",
            prepTime: "30 min + chill",
            difficulty: "Medium",
            ingredients: ["Ladyfingers", "Strong coffee", "Mascarpone", "Eggs", "Sugar", "Cocoa powder", "Marsala wine"],
            instructions: ["Make coffee mixture", "Whip mascarpone cream", "Layer cookies and cream", "Chill for 4 hours"],
            imageName: "tiramisu"
        )
    ]
    
    static func getRecipes(for category: String) -> [Recipe] {
        switch category {
        case "Breakfast": return breakfastRecipes
        case "Lunch": return lunchRecipes
        case "Dinner": return dinnerRecipes
        case "Desert": return desertRecipes
        default: return []
        }
    }
}

// Category Detail View
struct CategoryDetailView: View {
    let category: String
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Header
                VStack {
                    Text("\(category) Recipes")
                        .font(.largeTitle)
                        .fontWeight(.light)
                        .foregroundColor(.white)
                        .padding(.top, 20)
                    
                    Text("Delicious \(category.lowercased()) options for you")
                        .font(.subheadline)
                        .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.7))
                        .padding(.bottom, 20)
                }
                .frame(maxWidth: .infinity)
                .background(Color(red: 0.4, green: 0.25, blue: 0.1))
                
                // Recipes List
                LazyVStack(spacing: 15) {
                    ForEach(RecipeData.getRecipes(for: category), id: \.id) { recipe in
                        RecipeCard(recipe: recipe)
                    }
                }
                .padding(.all, 20)
                .background(Color(red: 0.6, green: 0.4, blue: 0.25))
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(red: 0.6, green: 0.4, blue: 0.25))
    }
}

// Recipe Card View
struct RecipeCard: View {
    let recipe: Recipe
    
    var body: some View {
        NavigationLink(destination: RecipeDetailView(recipe: recipe)) {
            HStack(spacing: 15) {
                // Recipe Image
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(red: 0.8, green: 0.6, blue: 0.4))
                    .frame(width: 80, height: 80)
                    .overlay(
                        Group {
                            if let uiImage = UIImage(named: recipe.imageName) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 80, height: 80)
                                    .clipped()
                                    .cornerRadius(12)
                            } else {
                                Image(systemName: "fork.knife")
                                    .font(.system(size: 30))
                                    .foregroundColor(.white)
                            }
                        }
                    )
                
                // Recipe Info
                VStack(alignment: .leading, spacing: 4) {
                    Text(recipe.name)
                        .font(.headline)
                        .foregroundColor(.white)
                        .lineLimit(1)
                    
                    Text(recipe.description)
                        .font(.caption)
                        .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.7))
                        .lineLimit(2)
                    
                    HStack {
                        Label(recipe.prepTime, systemImage: "clock")
                        Spacer()
                        Label(recipe.difficulty, systemImage: "star.fill")
                    }
                    .font(.caption2)
                    .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.7))
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color(red: 0.7, green: 0.5, blue: 0.3))
            .cornerRadius(12)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// Recipe Detail View
struct RecipeDetailView: View {
    let recipe: Recipe
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Recipe Image
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(red: 0.8, green: 0.6, blue: 0.4))
                    .frame(height: 200)
                    .overlay(
                        Group {
                            if let uiImage = UIImage(named: recipe.imageName) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(height: 200)
                                    .clipped()
                                    .cornerRadius(16)
                            } else {
                                Image(systemName: "fork.knife")
                                    .font(.system(size: 60))
                                    .foregroundColor(.white)
                            }
                        }
                    )
                
                // Recipe Info
                VStack(alignment: .leading, spacing: 10) {
                    Text(recipe.name)
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text(recipe.description)
                        .font(.body)
                        .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.7))
                    
                    HStack(spacing: 20) {
                        Label(recipe.prepTime, systemImage: "clock")
                        Label(recipe.difficulty, systemImage: "star.fill")
                    }
                    .font(.caption)
                    .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.7))
                }
                
                // Ingredients
                VStack(alignment: .leading, spacing: 10) {
                    Text("Ingredients")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    ForEach(recipe.ingredients, id: \.self) { ingredient in
                        Text("• \(ingredient)")
                            .font(.body)
                            .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.7))
                    }
                }
                .padding()
                .background(Color(red: 0.7, green: 0.5, blue: 0.3))
                .cornerRadius(12)
                
                // Instructions
                VStack(alignment: .leading, spacing: 10) {
                    Text("Instructions")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    ForEach(Array(recipe.instructions.enumerated()), id: \.offset) { index, instruction in
                        Text("\(index + 1). \(instruction)")
                            .font(.body)
                            .foregroundColor(Color(red: 0.9, green: 0.8, blue: 0.7))
                            .padding(.bottom, 5)
                    }
                }
                .padding()
                .background(Color(red: 0.7, green: 0.5, blue: 0.3))
                .cornerRadius(12)
            }
            .padding()
        }
        .background(Color(red: 0.6, green: 0.4, blue: 0.25))
        .navigationBarTitleDisplayMode(.inline)
    }
}
struct SearchView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color(red: 0.4, green: 0.25, blue: 0.1)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text("Search")
                        .font(.largeTitle)
                        .fontWeight(.light)
                        .foregroundColor(.white)
                    
                    SearchBar()
                    
                    Text("Search for your favorite recipes")
                        .font(.body)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

struct SearchBar: View {
    @State private var searchText = ""
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            TextField("Search recipes...", text: $searchText)
                .textFieldStyle(PlainTextFieldStyle())
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
    }
}

struct FavoritesView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color(red: 0.4, green: 0.25, blue: 0.1)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text("Favorites")
                        .font(.largeTitle)
                        .fontWeight(.light)
                        .foregroundColor(.white)
                    
                    Image(systemName: "heart.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.red)
                    
                    Text("Your favorite recipes will appear here")
                        .font(.body)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

struct ProfileView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color(red: 0.4, green: 0.25, blue: 0.1)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text("Profile")
                        .font(.largeTitle)
                        .fontWeight(.light)
                        .foregroundColor(.white)
                    
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(Color(red: 0.8, green: 0.6, blue: 0.4))
                    
                    Text("Welcome to Flavours of Home")
                        .font(.title2)
                        .foregroundColor(.white)
                    
                    VStack(alignment: .leading, spacing: 10) {
                        ProfileOption(title: "My Recipes", icon: "book.fill")
                        ProfileOption(title: "Settings", icon: "gear.fill")
                        ProfileOption(title: "About", icon: "info.circle.fill")
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

struct ProfileOption: View {
    let title: String
    let icon: String
    
    var body: some View {
        Button(action: {
            print("\(title) tapped")
        }) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(Color(red: 0.8, green: 0.6, blue: 0.4))
                    .frame(width: 30)
                
                Text(title)
                    .font(.body)
                    .foregroundColor(.white)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color(red: 0.6, green: 0.4, blue: 0.25))
            .cornerRadius(10)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
