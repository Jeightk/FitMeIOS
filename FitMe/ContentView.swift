import SwiftUI
import CoreData

struct ContentView: View {
    @EnvironmentObject private var viewModel: FoodViewModel
    
    @AppStorage("dailyCalorieGoal") private var caloriesGoal: Int = 0
    @AppStorage("dailyProteinGoal") private var proteinGoal: Int = 0
    @State private var fatGoal: Int = 150
    @State private var carbsGoal: Int = 150
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Item.timestamp, ascending: true)],
        animation: .default
    )
    private var items: FetchedResults<Item>
    
    var body: some View {
        NavigationView {
            mainContent
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        HStack(spacing: 0) {
                            Text("Fit")
                                .foregroundColor(.red)
                                .font(.system(size: 32, weight: .bold))
                            Text("Me")
                                .foregroundColor(.primary)
                                .font(.system(size: 32, weight: .bold))
                        }
                    }
                    
                    ToolbarItem(placement: .navigationBarTrailing) {
                        NavigationLink(destination: ProfileView()) {
                            Image(systemName: "person.fill")
                                .resizable()
                                .scaledToFit()
                                .foregroundStyle(.clear) // so the default color doesn't appear
                                .frame(width: 30, height: 30)
                                .background(
                                    LinearGradient(
                                        colors: [.red, .white],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                    .mask(
                                        Image(systemName: "person.fill")
                                            .resizable()
                                            .scaledToFit()
                                    )
                                )
                        }
                    }
                }
        }
        .preferredColorScheme(.dark)
    }
}

extension ContentView {
    
    // MARK: - Main Content
    private var mainContent: some View {
        ScrollView {
            VStack(spacing: 20) {
                headerSection
                macroSection(title: "Calories", total: viewModel.totalCalories, goal: caloriesGoal, color: .red)
                macroSection(title: "Protein", total: viewModel.totalProtein, goal: proteinGoal, color: .red)
                macroSection(title: "Fats", total: viewModel.totalFats, goal: fatGoal, color: .red)
                macroSection(title: "Carbs", total: viewModel.totalCarbs, goal: carbsGoal, color: .red)
                
                HStack(spacing: 16) {
                    addMealButton
                        .frame(maxWidth: .infinity, minHeight: 55)

                    foodLogButton
                        .frame(maxWidth: .infinity, minHeight: 55)
                }
                .padding()
                .background(
                    LinearGradient(colors: [.red, .white],
                                   startPoint: .leading,
                                   endPoint: .trailing)
                )
                .mask(
                    HStack(spacing: 16) {
                        RoundedRectangle(cornerRadius: 10).frame(maxWidth: .infinity, minHeight: 55)
                        RoundedRectangle(cornerRadius: 10).frame(maxWidth: .infinity, minHeight: 55)
                    }
                    .padding()
                )





                
                
                Spacer()
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
    }
    
    // MARK: - Header
    private var headerSection: some View {
        Text("Today's Macros")
            .font(.title)
    }
    
    // MARK: - Macro Progress Bar
    private func macroSection(title: String, total: Double, goal: Int, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .bold()
                .font(.headline)
            
            Text("\(Int(total)) / \(goal) \(title == "Calories" ? "kcal" : "g")")
                .font(.headline)
            
            ZStack(alignment: .leading) {
                Capsule()
                    .frame(height: 20)
                    .foregroundColor(Color.gray.opacity(0.3))
                
                Capsule()
                    .frame(width: goal == 0 ? 0 : CGFloat(total) / CGFloat(goal) * UIScreen.main.bounds.width * 0.8,
                           height: 20)
                    .foregroundColor(color)
                    .animation(.easeInOut(duration: 0.4), value: total)
            }
            .frame(width: UIScreen.main.bounds.width * 0.8)
        }
    }
    
    // MARK: - Add Meal Button
    private var addMealButton: some View {
        NavigationLink(destination: FoodSearchView()) {
            Text("Add Meal")
                .font(.headline)
                .padding()
                .foregroundColor(.black)
                .cornerRadius(10)
        }
        .padding(.horizontal)
    }
    
    // MARK: - Food Log Button
    private var foodLogButton: some View {
        NavigationLink(destination: FoodLogView()) {
            Text("Food Log")
                .font(.headline)
                .padding()
                .foregroundColor(.black)
                .cornerRadius(10)
        }
        .padding(.horizontal)
    }
    
    // MARK: - Delete Items
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            offsets.map { items[$0] }.forEach(viewContext.delete)

            do {
                try viewContext.save()
            } catch {
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
        }
    }
}
