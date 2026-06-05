import 'package:iconsax/iconsax.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

abstract final class MockData {
  static const double currentSpend   = 35680.50;
  static const double lastMonthSpend = 32450.75;
  static const double budget         = 50000.00;
  static const String userName       = 'Abishek';
  static const String monthLabel     = 'June 2025';

  static double get pctChange =>
      ((currentSpend - lastMonthSpend) / lastMonthSpend) * 100;
  static double get budgetPct =>
      (currentSpend / budget).clamp(0.0, 1.0);
  static double get remaining => budget - currentSpend;
  static const List<double> weeklySpend = [3200, 5100, 2750, 6800, 4050, 5700, 5270];
  static const List<String> weekDays    = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  static final List<CategorySummary> categories = [
    const CategorySummary(
      category: TxCategory.food,
      color: AppColors.catFood,
      icon: Iconsax.cake,
      total: 7240.40,
      count: 18,
    ),
    const CategorySummary(
      category: TxCategory.travel,
      color: AppColors.catTravel,
      icon: Iconsax.airplane,
      total: 9320.00,
      count: 7,
    ),
    const CategorySummary(
      category: TxCategory.shopping,
      color: AppColors.catShop,
      icon: Iconsax.bag_2,
      total: 5440.20,
      count: 12,
    ),
    const CategorySummary(
      category: TxCategory.entertainment,
      color: AppColors.catFun,
      icon: Iconsax.music,
      total: 1750.80,
      count: 8,
    ),
    const CategorySummary(
      category: TxCategory.health,
      color: AppColors.catHealth,
      icon: Iconsax.health,
      total: 2870.00,
      count: 4,
    ),
    const CategorySummary(
      category: TxCategory.bills,
      color: AppColors.catBills,
      icon: Iconsax.flash_1,
      total: 5720.24,
      count: 5,
    ),
    const CategorySummary(
      category: TxCategory.subscriptions,
      color: AppColors.catSubs,
      icon: Iconsax.refresh_circle,
      total: 1270.00,
      count: 3,
    ),
    const CategorySummary(
      category: TxCategory.other,
      color: AppColors.catOther,
      icon: Iconsax.more_circle,
      total: 2000.00,
      count: 0,
    ),
  ];

  static final List<Transaction> transactions = [
    Transaction(id: 't01', title: 'IndiGo Airlines',       subtitle: 'Delhi → Mumbai',               amount: 5200.00,  date: DateTime(2025,6,28), category: TxCategory.travel),
    Transaction(id: 't02', title: 'Swiggy Instamart',      subtitle: 'Grocery delivery',              amount: 345.80,   date: DateTime(2025,6,27), category: TxCategory.food),
    Transaction(id: 't03', title: 'Netflix Premium',       subtitle: 'Monthly subscription',          amount: 649.00,   date: DateTime(2025,6,27), category: TxCategory.subscriptions),
    Transaction(id: 't04', title: 'Zomato',                subtitle: 'Dinner · The Bombay Canteen',   amount: 580.40,   date: DateTime(2025,6,26), category: TxCategory.food),
    Transaction(id: 't05', title: 'BPCL Fuel',             subtitle: 'Petrol · Andheri West',         amount: 450.00,   date: DateTime(2025,6,26), category: TxCategory.bills),
    Transaction(id: 't06', title: 'Myntra',                subtitle: 'Clothing haul',                 amount: 1899.90,  date: DateTime(2025,6,25), category: TxCategory.shopping),
    Transaction(id: 't07', title: 'Apollo Pharmacy',       subtitle: 'Vitamins & supplements',        amount: 625.50,   date: DateTime(2025,6,25), category: TxCategory.health),
    Transaction(id: 't08', title: 'Salary Credit',         subtitle: 'Infycon Technologies',          amount: 85000.00, date: DateTime(2025,6,24), category: TxCategory.other, isCredit: true),
    Transaction(id: 't09', title: 'BEST Bus Pass',         subtitle: 'Monthly commute pass',          amount: 280.00,   date: DateTime(2025,6,24), category: TxCategory.travel),
    Transaction(id: 't10', title: 'BookMyShow',            subtitle: 'Interstellar · 2 seats',        amount: 560.00,   date: DateTime(2025,6,23), category: TxCategory.entertainment),
    Transaction(id: 't11', title: 'Amazon',                subtitle: 'Mechanical keyboard',           amount: 4500.00,  date: DateTime(2025,6,23), category: TxCategory.shopping),
    Transaction(id: 't12', title: 'Starbucks',             subtitle: 'Cold brew · BKC',               amount: 420.50,   date: DateTime(2025,6,23), category: TxCategory.food),
    Transaction(id: 't13', title: 'Reliance Jio',          subtitle: 'Mobile recharge · 2GB/day',    amount: 299.00,   date: DateTime(2025,6,22), category: TxCategory.bills),
    Transaction(id: 't14', title: 'Ola Electric',          subtitle: 'Scooter rental · 3 hrs',        amount: 180.00,   date: DateTime(2025,6,22), category: TxCategory.travel),
    Transaction(id: 't15', title: 'Cult.fit',              subtitle: 'Gym membership · June',         amount: 1299.00,  date: DateTime(2025,6,21), category: TxCategory.health),
    Transaction(id: 't16', title: 'Spotify Family',        subtitle: 'Music · family plan',           amount: 179.00,   date: DateTime(2025,6,21), category: TxCategory.subscriptions),
    Transaction(id: 't17', title: 'BigBasket',             subtitle: 'Monthly grocery box',           amount: 1120.30,  date: DateTime(2025,6,20), category: TxCategory.food),
    Transaction(id: 't18', title: 'MakeMyTrip',            subtitle: 'Hotel · Goa 2N',                amount: 5600.00,  date: DateTime(2025,6,20), category: TxCategory.travel),
    Transaction(id: 't19', title: 'HDFC Credit Card',      subtitle: 'Bill payment',                  amount: 12000.00, date: DateTime(2025,6,19), category: TxCategory.bills),
    Transaction(id: 't20', title: 'Ajio',                  subtitle: 'Sneakers · Nike Air Max',       amount: 4999.00,  date: DateTime(2025,6,19), category: TxCategory.shopping),
    Transaction(id: 't21', title: 'Haldirams',             subtitle: 'Snacks · Juhu outlet',          amount: 145.20,   date: DateTime(2025,6,18), category: TxCategory.food),
    Transaction(id: 't22', title: 'Rapido',                subtitle: 'Bike taxi · office',            amount: 65.00,    date: DateTime(2025,6,18), category: TxCategory.travel),
    Transaction(id: 't23', title: 'Decathlon',             subtitle: 'Yoga mat & resistance bands',   amount: 1200.00,  date: DateTime(2025,6,17), category: TxCategory.health),
    Transaction(id: 't24', title: 'Steam',                 subtitle: 'Summer sale · 4 games',         amount: 890.00,   date: DateTime(2025,6,17), category: TxCategory.entertainment),
    Transaction(id: 't25', title: 'iCloud+',               subtitle: '200 GB storage plan',           amount: 75.00,    date: DateTime(2025,6,17), category: TxCategory.subscriptions),
    Transaction(id: 't26', title: 'Pizza Hut',             subtitle: 'Pan pizza · family meal',       amount: 680.40,   date: DateTime(2025,6,16), category: TxCategory.food),
    Transaction(id: 't27', title: 'IndiGo',                subtitle: 'Mumbai → Delhi · one way',      amount: 3200.00,  date: DateTime(2025,6,16), category: TxCategory.travel),
    Transaction(id: 't28', title: 'Electricity Bill',      subtitle: 'MSEDCL · June',                 amount: 1850.00,  date: DateTime(2025,6,15), category: TxCategory.bills),
    Transaction(id: 't29', title: 'Nykaa',                 subtitle: 'Skincare essentials',           amount: 1580.80,  date: DateTime(2025,6,15), category: TxCategory.shopping),
    Transaction(id: 't30', title: "McDonald's",            subtitle: 'McSpicy meal · 2 combos',       amount: 480.00,   date: DateTime(2025,6,14), category: TxCategory.food),
    Transaction(id: 't31', title: 'Uber',                  subtitle: 'Airport drop · T2',             amount: 650.50,   date: DateTime(2025,6,14), category: TxCategory.travel),
    Transaction(id: 't32', title: 'PharmEasy',             subtitle: 'Prescription medicines',        amount: 780.00,   date: DateTime(2025,6,13), category: TxCategory.health),
    Transaction(id: 't33', title: 'Prime Video',           subtitle: 'Annual subscription',           amount: 1499.00,  date: DateTime(2025,6,13), category: TxCategory.subscriptions),
    Transaction(id: 't34', title: 'Freelance Credit',      subtitle: 'UI/UX project · client',        amount: 25000.00, date: DateTime(2025,6,12), category: TxCategory.other, isCredit: true),
    Transaction(id: 't35', title: 'Meesho',                subtitle: 'Home décor items',              amount: 890.40,   date: DateTime(2025,6,12), category: TxCategory.shopping),
    Transaction(id: 't36', title: 'Chaayos',               subtitle: 'Cutting chai & snacks',         amount: 95.80,    date: DateTime(2025,6,12), category: TxCategory.food),
    Transaction(id: 't37', title: 'Water Bill',            subtitle: 'MCGM · monthly',                amount: 250.00,   date: DateTime(2025,6,11), category: TxCategory.bills),
    Transaction(id: 't38', title: 'PVR Cinemas',           subtitle: 'Weekend double feature',        amount: 680.00,   date: DateTime(2025,6,11), category: TxCategory.entertainment),
    Transaction(id: 't39', title: 'Flipkart',              subtitle: 'Earbuds · boAt Airdopes',       amount: 1299.00,  date: DateTime(2025,6,10), category: TxCategory.shopping),
    Transaction(id: 't40', title: 'Naturals Ice Cream',    subtitle: 'Alphonso mango pack',           amount: 220.80,   date: DateTime(2025,6,10), category: TxCategory.food),
    Transaction(id: 't41', title: 'IRCTC',                 subtitle: 'Train · CSMT → Pune',           amount: 450.00,   date: DateTime(2025,6,9),  category: TxCategory.travel),
    Transaction(id: 't42', title: 'Dr. Rathi Clinic',      subtitle: 'Consultation + tests',          amount: 1200.00,  date: DateTime(2025,6,9),  category: TxCategory.health),
    Transaction(id: 't43', title: 'Hotstar',               subtitle: 'Cricket season pass',           amount: 899.00,   date: DateTime(2025,6,8),  category: TxCategory.subscriptions),
    Transaction(id: 't44', title: 'The Bombay Store',      subtitle: 'Gift hamper · festive',         amount: 1400.00,  date: DateTime(2025,6,8),  category: TxCategory.shopping),
    Transaction(id: 't45', title: "Domino's",              subtitle: 'Pizza · game night',            amount: 580.60,   date: DateTime(2025,6,7),  category: TxCategory.food),
    Transaction(id: 't46', title: 'Tata Power',            subtitle: 'Electricity prepaid',           amount: 750.25,   date: DateTime(2025,6,7),  category: TxCategory.bills),
    Transaction(id: 't47', title: 'RedBus',                subtitle: 'Sleeper bus · Nashik',          amount: 480.00,   date: DateTime(2025,6,6),  category: TxCategory.travel),
    Transaction(id: 't48', title: 'Lenskart',              subtitle: 'Blue light glasses',            amount: 1299.00,  date: DateTime(2025,6,6),  category: TxCategory.health),
    Transaction(id: 't49', title: 'Notion Pro',            subtitle: 'Annual workspace plan',         amount: 1900.00,  date: DateTime(2025,6,5),  category: TxCategory.subscriptions),
    Transaction(id: 't50', title: 'H&M Online',            subtitle: 'Summer collection',             amount: 2490.70,  date: DateTime(2025,6,5),  category: TxCategory.shopping),
    Transaction(id: 't51', title: 'Barbeque Nation',       subtitle: 'Dinner · weekend outing',       amount: 1800.00,  date: DateTime(2025,6,4),  category: TxCategory.food),
    Transaction(id: 't52', title: 'Rental Income',         subtitle: 'Andheri flat · June',           amount: 18000.00, date: DateTime(2025,6,3),  category: TxCategory.other, isCredit: true),
    Transaction(id: 't53', title: 'Ola Cab',               subtitle: 'Weekend trip',                  amount: 380.00,   date: DateTime(2025,6,3),  category: TxCategory.travel),
    Transaction(id: 't54', title: 'Society Maintenance',   subtitle: 'June building charges',         amount: 3500.00,  date: DateTime(2025,6,2),  category: TxCategory.bills),
    Transaction(id: 't55', title: 'Laser Zone',            subtitle: 'Laser tag · birthday party',   amount: 980.00,   date: DateTime(2025,6,2),  category: TxCategory.entertainment),
    Transaction(id: 't56', title: 'Vijay Sales',           subtitle: 'Extension cord + LED strip',    amount: 750.00,   date: DateTime(2025,6,1),  category: TxCategory.shopping),
    Transaction(id: 't57', title: 'Café Coffee Day',       subtitle: 'Cold brew · morning',           amount: 190.40,   date: DateTime(2025,6,1),  category: TxCategory.food),
  ];

  static CategorySummary summaryFor(TxCategory cat) =>
      categories.firstWhere((c) => c.category == cat);
}