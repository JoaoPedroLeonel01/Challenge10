import UIKit // <<< IMPORTANTE

struct Cappuccino: Drink {
    var name: String = "Cappuccino"
    var description: String = "Um clássico cremoso com café, leite vaporizado e espuma."
    var image: UIImage? = UIImage(named: "capuccino.jpg")
    var cost: Double = 8.00
    var ingredients: [String] = ["Coffee", "Water", "Sugar", "Milk", "Cocoa Powder", "Cinnamon"]
}
