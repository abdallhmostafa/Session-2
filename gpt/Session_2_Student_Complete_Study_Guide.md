
# Session 2 Student Complete Study Guide

## Cover

**Flutter Beginner Diploma**  
**Session 2:** Loops + Functions + Collections + OOP Part 1  
**Track:** One growing E-commerce app  
**Today output:** Console Store Brain  
**Duration:** 4 hours  
**Language:** Egyptian Arabic + English technical terms

> النهارده هنبني عقل صغير لتطبيق E-commerce بالـ Dart console: products, search, filter, cart preview, and total calculation.

---

## Slide 1 - Recap: هنحل Homework Session 1 مع بعض

**Purpose:** نراجع Session 1 من غير Quiz.

### اللي هنراجعه مع بعض

- يعني إيه Program؟
- Compiler بيعمل إيه؟
- الفرق بين Dart و Flutter؟
- الفرق بين Native و Cross-platform؟
- ليه Flutter مناسب لبناء E-commerce app يشتغل على Android و iOS؟
- إزاي Grade + Access Checker كان بيستخدم variables و conditions؟

### Discussion activity

افتح Homework Session 1 وشوف:

1. فين قراءة input؟
2. فين التحويل من text لرقم؟
3. فين condition بتاعة pass/fail؟
4. فين `switch`؟
5. فين `final` و `const`؟

### Question

لو `gradeText` جاي من المستخدم كـ `String`، ليه مينفعش نقارنه مباشرة بـ `passingGrade`؟

---

## Slide 2 - How I Am

**Purpose:** تعرف توصل للمدرب ومصادره بعد السيشن.

- Telegram: TODO - add Telegram link
- LinkedIn: https://www.linkedin.com/in/abdallh-mostafa-elrabiey/
- Portfolio: https://abdallh-mostafa-portfolio.web.app/
- Instagram: TODO - add Instagram link

---

## Slide 3 - Course Roadmap: 12-session E-commerce track

**Purpose:** تعرف إحنا واقفين فين في الرحلة.

1. Dart Flow + Variables + Conditions - DONE
2. Loops + Functions + Collections + OOP Part 1 - Today
3. OOP Part 2 + Null Safety + Exceptions + Async
4. Flutter Structure + Widget Tree + Stateless/Stateful + setState
5. Layouts + Constraints + Responsive UI
6. Inspector + Themes + Assets + pub.dev + Git basics GUI
7. Lists + Grids + Navigation + Passing Data
8. UI Components + Animations + Checkout Form + dispose
9. State Management: Provider + SharedPreferences
10. Beginner MVC + Models + JSON
11. API Concepts + Dio GET + CRUD + initState + Provider Integration
12. Final Integration + GitHub Delivery + Demo

### Today position

إحنا لسه في Dart foundation. قبل ما نعمل UI، لازم دماغ التطبيق نفسها تكون مفهومة: products, cart, total, search, filter.

### Question

إيه اللي ممكن يحصل لو دخلنا Flutter UI قبل ما نفهم loops و functions كويس؟

---

## Slide 4 - Session Format

**Purpose:** تعرف شكل السيشن.

1. Recap من Session 1.
2. Problem قبل الحل.
3. Simple explanation.
4. Worked examples.
5. Common mistakes.
6. Guided exercise بدون solution.
7. Final guided build.
8. Homework.

### Rule

مش هنحفظ syntax. هنفهم المشكلة، نكتب كود صغير، نغلط، نصلح، وبعدين نكبره ناحية E-commerce app.

---

## Slide 5 - What You Learn Today

By the end of this session, you should be able to:

- Use `for`, `while`, `do-while`, and `for-in`.
- Use `break` and `continue`.
- Create functions that print actions or return values.
- Understand `void` vs `return`.
- Use positional, named, and `required` parameters.
- Use typed `List` and simple `Map`.
- Create a basic `Product` class.
- Create objects from a class.
- Use fields, constructor, methods, and basic validation.
- Build a console cart total calculator.

### Question

في تطبيق E-commerce، إيه أمثلة لحاجات محتاجة repetition؟

---

## Slide 6 - Big Problem: Copy/Paste does not scale

### Base ground

لو عندنا 3 منتجات، ممكن نعمل كده:

```dart
void main() {
  print('Product: Laptop');
  print('Product: Mouse');
  print('Product: Keyboard');
}
```

### Pain

ده شغال، بس مش عملي:

- لو المنتجات بقت 30؟
- لو شكل الطباعة اتغير؟
- لو عايزين نعمل search؟
- لو المنتجات جاية من API بعدين؟

### Mental model

بدل ما تكرر بإيدك، خليك عامل عامل على رف المنتجات، يمشي على منتج منتج.

### Question

إيه المشكلة الأكبر في copy/paste: إنه طويل بس، ولا إنه صعب يتعدل ويتوسع؟

### Step-guided exercise - no solution

1. اكتب 5 product names كـ `print()` منفصلين.
2. غيّر شكل الطباعة لكل السطور.
3. لاحظ أنت عدلت كام سطر.
4. اكتب تعليق فوق الكود يشرح ليه الطريقة دي مش هتكبر معانا.

---

## Slide 7 - Loop Concept

### Simple definition

`loop` يعني تكرار جزء من الكود أكتر من مرة.

### Why we need it

في E-commerce app، هنحتاج نكرر:

- Print products.
- Calculate cart lines.
- Search products.
- Filter categories.
- Later: render product cards in Flutter.

### Visual idea

Product shelf: Laptop, Mouse, Keyboard. Pointer moves one step each time and prints current product.

### Worked example 1

```dart
void main() {
  for (int number = 1; number <= 5; number++) {
    print('Product number $number');
  }
}
```

### Symbols

- `for`: start loop.
- `int number = 1`: counter starts from 1.
- `number <= 5`: condition.
- `number++`: add 1 after each round.
- `{ }`: code repeated.

### Worked example 2

```dart
void main() {
  for (int orderNumber = 1; orderNumber <= 3; orderNumber++) {
    print('Processing order $orderNumber');
  }
}
```

### Common mistake

```dart
for (int number = 1; number <= 5;) {
  print(number);
}
```

Missing update can create infinite loop.

### Question

في `for`, إيه الثلاث أجزاء اللي بتتحكم في التكرار؟

### Step-guided exercise - no solution

1. اعمل loop يطبع order numbers من 1 لـ 5.
2. غيّر البداية تخليها من 0.
3. غيّر النهاية تخليها 10.
4. اكتب تعليق يشرح دور `number++`.

---

## Slide 8 - for loop with List index

### Base ground

A `List` stores many values in order.

```dart
void main() {
  final products = ['Laptop', 'Mouse', 'Keyboard'];

  for (int index = 0; index < products.length; index++) {
    print('${index + 1}. ${products[index]}');
  }
}
```

### Worked example 1

Print all products with numbers.

```dart
void main() {
  final products = ['Laptop', 'Mouse', 'Keyboard'];

  for (int index = 0; index < products.length; index++) {
    print('Product ${index + 1}: ${products[index]}');
  }
}
```

### Worked example 2

Print only products after first item.

```dart
void main() {
  final products = ['Laptop', 'Mouse', 'Keyboard'];

  for (int index = 1; index < products.length; index++) {
    print(products[index]);
  }
}
```

### Common mistake: off-by-one

```dart
for (int index = 0; index <= products.length; index++) {
  print(products[index]);
}
```

`<=` هنا غلط لأن آخر index هو `length - 1`.

### Question

لو List فيها 3 items، إيه indexes الصح؟

### Step-guided exercise - no solution

1. اعمل List فيها 5 product names.
2. اطبعهم باستخدام `for` و `index`.
3. اطبع رقم المنتج قبل اسمه.
4. جرّب تستخدم `<=` بدل `<` وشوف الخطأ.
5. ارجع صلحها.

---

## Slide 9 - for-in loop

### Simple definition

`for-in` يلف على كل item مباشرة من غير ما تحتاج index.

### Worked example 1

```dart
void main() {
  final products = ['Laptop', 'Mouse', 'Keyboard'];

  for (final product in products) {
    print('Product: $product');
  }
}
```

### Worked example 2

```dart
void main() {
  final categories = ['electronics', 'fashion', 'grocery'];

  for (final category in categories) {
    print('Category: $category');
  }
}
```

### When to use it

استخدم `for-in` لما تكون محتاج item نفسه ومش محتاج index.

### Common mistake

تحاول تستخدم `index` جوه `for-in` وهو مش موجود.

### Question

إمتى تستخدم `for` العادي بدل `for-in`؟

### Step-guided exercise - no solution

1. اعمل List categories.
2. اطبع كل category بـ `for-in`.
3. أضف category جديدة.
4. شغل الكود وتأكد إنها اتطبعت.

---

## Slide 10 - while loop

### Simple definition

`while` يكرر طالما condition true.

### Worked example 1

```dart
void main() {
  int attempts = 1;

  while (attempts <= 3) {
    print('Login attempt $attempts');
    attempts++;
  }
}
```

### Worked example 2

```dart
void main() {
  int quantity = 1;

  while (quantity <= 5) {
    print('Selected quantity: $quantity');
    quantity++;
  }
}
```

### Common mistake: infinite loop

```dart
while (quantity <= 5) {
  print(quantity);
}
```

`quantity` مش بتتغير، فالcondition هتفضل true.

### Question

إيه الحاجة اللي لازم تتأكد منها في أي `while` loop؟

### Step-guided exercise - no solution

1. اعمل `while` يطبع quantity من 1 لـ 4.
2. ضع update للquantity.
3. امسح update وشوف البرنامج هيعمل إيه.
4. رجّع update واكتب تعليق يشرح السبب.

---

## Slide 11 - do-while loop

### Simple definition

`do-while` يشغل الكود مرة واحدة على الأقل، وبعدها يفحص الشرط.

### Worked example 1

```dart
void main() {
  int quantity = 1;

  do {
    print('Quantity: $quantity');
    quantity++;
  } while (quantity <= 3);
}
```

### Worked example 2

```dart
void main() {
  bool shouldShowMenu = false;

  do {
    print('Show menu one time');
  } while (shouldShowMenu);
}
```

Even when condition is false, it prints once.

### Common mistake

تستخدم `do-while` وأنت محتاج تفحص الشرط قبل أول مرة. في الحالة دي `while` أوضح.

### Question

إيه الفرق العملي بين `while` و `do-while`؟

### Step-guided exercise - no solution

1. اعمل `do-while` يطبع menu مرة واحدة.
2. خلي condition false.
3. شوف هل اتطبع ولا لا.
4. اكتب تعليق يشرح النتيجة.

---

## Slide 12 - break and continue

### `break`

`break` يوقف loop بالكامل.

### Worked example 1

```dart
void main() {
  final products = ['Laptop', 'Mouse', 'Keyboard'];

  for (final product in products) {
    if (product == 'Mouse') {
      print('Found Mouse');
      break;
    }

    print('Checking $product');
  }
}
```

### `continue`

`continue` يسيب اللفة الحالية ويكمل اللي بعدها.

### Worked example 2

```dart
void main() {
  final products = ['Laptop', 'Mouse', 'Keyboard'];

  for (final product in products) {
    if (product == 'Mouse') {
      continue;
    }

    print('Available product: $product');
  }
}
```

### Common mistakes

- تحط `break` بدري فتوقف search قبل ما يكمل.
- تحط `continue` قبل `print` فتتفاجئ إن item مش اتطبع.

### Question

في search عن منتج واحد، غالبا هنستخدم `break` ولا `continue`؟ وليه؟

### Step-guided exercise - no solution

1. اعمل List products.
2. اكتب loop يبحث عن product name.
3. استخدم `break` لما تلاقيه.
4. اكتب loop تاني يتجاهل product معين باستخدام `continue`.

---

## Slide 13 - Functions: problem before solution

### Base ground

الكود ده شغال، بس فيه repetition:

```dart
void main() {
  print('Mouse x2 = ${350 * 2}');
  print('Keyboard x1 = ${900 * 1}');
  print('Coffee x2 = ${180 * 2}');
}
```

### Pain

لو شكل line اتغير، هتعدل كل print.

### Simple definition

Function = block of code له اسم، تقدر تستخدمه أكتر من مرة.

### Visual analogy

Function = ماكينة. تدخل name, price, quantity. تطلع line أو total.

### Question

إيه الفرق بين إنك تكتب نفس الكود 3 مرات وبين إنك تحطه في function؟

---

## Slide 14 - void function

### Definition

`void` function تعمل action، بس مش بترجع value.

### Worked example 1

```dart
void printProductLine(String name, double price, int quantity) {
  print('$name x$quantity = ${price * quantity}');
}

void main() {
  printProductLine('Mouse', 350, 2);
}
```

### Worked example 2

```dart
void printSectionTitle(String title) {
  print('===== $title =====');
}

void main() {
  printSectionTitle('All Products');
  printSectionTitle('Cart');
}
```

### Symbols

- `void`: no returned value.
- `printProductLine`: function name.
- `String name`: parameter.
- `'Mouse'`: argument.

### Common mistake

تتعامل مع `void` function كأنها بترجع رقم.

### Question

ينفع أعمل `final total = printProductLine(...)` وأستخدم total كرقم؟ ليه؟

### Step-guided exercise - no solution

1. اكتب function اسمها `printProductName`.
2. تخليها تستقبل `String name`.
3. تطبع `Product: name`.
4. استدعيها مع 3 منتجات مختلفة.

---

## Slide 15 - Return function

### Definition

Function with `return` ترجع value للكود اللي استدعاها.

### Worked example 1

```dart
double calculateLineTotal(double price, int quantity) {
  return price * quantity;
}

void main() {
  final total = calculateLineTotal(350, 2);
  print('Total: $total');
}
```

### Worked example 2

```dart
String buildProductLabel(String name, String category) {
  return '$name - $category';
}

void main() {
  final label = buildProductLabel('Mouse', 'electronics');
  print(label);
}
```

### Key idea

`print` shows. `return` gives back.

### Common mistake

تنسى `return` في function المفروض ترجع `double`.

### Question

لو عايز أحسب cart total واستخدمه في discount بعد كده، أستخدم `print` ولا `return`؟

### Step-guided exercise - no solution

1. اكتب `calculateLineTotal`.
2. خليها تستقبل price و quantity.
3. خزّن النتيجة في variable.
4. اطبع النتيجة من `main`.

---

## Slide 16 - Parameters vs Arguments

### Simple definition

- Parameter: اسم الخانة في function definition.
- Argument: القيمة الحقيقية وقت function call.

### Worked example 1

```dart
void printProductLine(String name, double price, int quantity) {
  print('$name x$quantity = ${price * quantity}');
}

void main() {
  printProductLine('Mouse', 350, 2);
}
```

`name`, `price`, `quantity` are parameters.  
`'Mouse'`, `350`, `2` are arguments.

### Worked example 2

```dart
String createWelcomeMessage(String studentName) {
  return 'Welcome $studentName';
}

void main() {
  print(createWelcomeMessage('Ahmed'));
}
```

### Common mistake

تقول argument وأنت تقصد parameter. المهم تعرف الفرق في القراءة والتصحيح.

### Question

في `printProductLine('Mouse', 350, 2)`: إيه الـ arguments؟

### Step-guided exercise - no solution

1. اكتب function فيها 2 parameters.
2. استدعيها بـ 2 arguments.
3. اكتب comment يحدد مين parameters ومين arguments.

---

## Slide 17 - Positional Parameters

### Definition

Positional يعني القيمة تعتمد على ترتيبها.

### Worked example 1

```dart
double calculateLineTotal(double price, int quantity) {
  return price * quantity;
}
```

Call:

```dart
calculateLineTotal(350, 2);
```

### Worked example 2

```dart
void printProduct(String name, String category) {
  print('$name belongs to $category');
}
```

Call:

```dart
printProduct('Mouse', 'electronics');
```

### Common mistake

لو عندك values كتير أو نفس النوع، الترتيب ممكن يتلخبط.

### Question

ليه positional parameters ممكن تكون خطيرة في constructor فيه name, price, category, quantity؟

### Step-guided exercise - no solution

1. اكتب function بـ 3 positional parameters.
2. استدعيها صح.
3. بدّل ترتيب argumentين وشوف output.
4. اكتب تعليق يشرح المشكلة.

---

## Slide 18 - Named Parameters + required

### Definition

Named parameters بتخليك تبعت value باسمها.

### Worked example 1

```dart
double calculateLineTotal({
  required double price,
  required int quantity,
}) {
  return price * quantity;
}

void main() {
  final total = calculateLineTotal(price: 350, quantity: 2);
  print(total);
}
```

### Worked example 2

```dart
void printProduct({
  required String name,
  required String category,
}) {
  print('$name belongs to $category');
}

void main() {
  printProduct(name: 'Mouse', category: 'electronics');
}
```

### Symbols

- `{ }`: named parameters.
- `required`: value must be provided.
- `price: 350`: named argument.

### Common mistake

```dart
calculateLineTotal(350, 2);
```

This is wrong because the function expects named arguments.

### Question

إيه الميزة الكبيرة في call بالشكل ده: `price: 350, quantity: 2`؟

### Step-guided exercise - no solution

1. حوّل function عندك من positional لـ named parameters.
2. أضف `required`.
3. استدعيها بالطريقة الصحيحة.
4. جرّب تنسى اسم parameter وشوف الخطأ.

---

## Slide 19 - Default values

### Definition

Default value = قيمة جاهزة تستخدمها function لو caller مبعتهاش.

### Worked example 1

```dart
double calculateLineTotal({
  required double price,
  required int quantity,
  double discount = 0,
}) {
  return (price * quantity) - discount;
}
```

### Worked example 2

```dart
void printProductBadge({
  required String name,
  String badge = 'New',
}) {
  print('$name - $badge');
}
```

### Common mistake

تحط default value غير منطقي يخلي الحساب غلط، زي discount أكبر من total.

### Question

إمتى يكون default value مفيد؟

### Step-guided exercise - no solution

1. أضف `discount = 0` في calculation function.
2. استدعي function مرة بدون discount.
3. استدعيها مرة بdiscount.
4. قارن output.

---

## Slide 20 - Collections: Why many variables are bad

### Base ground

```dart
final product1 = 'Laptop';
final product2 = 'Mouse';
final product3 = 'Keyboard';
```

### Pain

دي مش طريقة مناسبة للبحث أو التكرار أو الحساب.

### Simple definition

Collection = مكان يخزن أكتر من value.

### Today scope

هنستخدم:

- `List`
- `Map`

مش هنستخدم `Set` النهارده.

### Question

لو المنتجات جايه من API بعدين، هل هتيجي كـ product1 و product2 ولا كـ collection؟

---

## Slide 21 - List

### Definition

`List` = ordered collection.

### Worked example 1

```dart
void main() {
  final productNames = <String>['Laptop', 'Mouse', 'Keyboard'];

  print(productNames[0]);
  print(productNames.length);
}
```

### Worked example 2

```dart
void main() {
  final productNames = <String>[];

  productNames.add('Laptop');
  productNames.add('Mouse');

  for (final name in productNames) {
    print(name);
  }
}
```

### Common mistake: List<dynamic>

```dart
final products = [];
products.add('Mouse');
products.add(350);
products.add(true);
```

Better: حدد type.

```dart
final productNames = <String>[];
```

### Question

ليه empty List محتاجة type واضح؟

### Step-guided exercise - no solution

1. اعمل empty List من نوع String.
2. أضف 5 products.
3. اطبعهم بـ `for-in`.
4. جرّب تضيف رقم وشوف IDE هيقول إيه.

---

## Slide 22 - Map

### Definition

`Map` = key -> value.

### Worked example 1

```dart
void main() {
  final stockByProduct = <String, int>{
    'Laptop': 5,
    'Mouse': 12,
    'Keyboard': 7,
  };

  print(stockByProduct['Mouse']);
}
```

### Worked example 2

```dart
void main() {
  final categoryByProduct = <String, String>{
    'Laptop': 'electronics',
    'T-shirt': 'fashion',
  };

  print(categoryByProduct['Laptop']);
}
```

### Common mistake: key typo

```dart
print(stockByProduct['mouse']);
```

`Mouse` غير `mouse`.

### Question

Map key typo ممكن يعمل bug ليه؟

### Step-guided exercise - no solution

1. اعمل Map باسم `priceByProduct`.
2. حط 3 products وأسعارهم.
3. اطبع سعر product موجود.
4. جرّب key غلط وشوف النتيجة.

---

## Slide 23 - Why OOP now?

### Base ground

لسه عندنا مشكلة:

```dart
final name = 'Mouse';
final price = 350.0;
final category = 'electronics';
final quantity = 2;
```

### Pain

المنتج مش 4 variables منفصلة. المنتج حاجة واحدة فيها بيانات وسلوك.

### Simple definition

- `class`: template.
- `object`: real thing created from class.

### Visual analogy

Class Product = استمارة منتج.  
Object = منتج فعلي متسجل في الاستمارة.

### Question

إيه أفضل: أبعث function أربع variables للمنتج، ولا أبعت object واحد اسمه product؟ وليه؟

---

## Slide 24 - Product Class fields

### Worked example 1

```dart
class Product {
  String name;
  double price;
  String category;
  int quantity;

  Product({
    required this.name,
    required this.price,
    required this.category,
    required this.quantity,
  });
}
```

### Symbols

- `class Product`: template name.
- `String name`: field.
- `Product(...)`: constructor.
- `required this.name`: required named parameter assigned to field.

### Worked example 2

```dart
void main() {
  final mouse = Product(
    name: 'Mouse',
    price: 350,
    category: 'electronics',
    quantity: 2,
  );

  print(mouse.name);
}
```

### Common mistake

تنسى parameter name:

```dart
Product('Mouse', 350, 'electronics', 2);
```

ده مش هينفع مع constructor اللي معمول named parameters.

### Question

ليه `Product(name: 'Mouse', price: 350...)` أوضح من positional constructor؟

### Step-guided exercise - no solution

1. اكتب `Product` class بنفس fields.
2. اعمل object اسمه `laptop`.
3. اطبع name و price.
4. اعمل object تاني مختلف.

---

## Slide 25 - Methods inside class

### Definition

Method = function جوه class.

### Worked example 1

```dart
class Product {
  String name;
  double price;
  String category;
  int quantity;

  Product({
    required this.name,
    required this.price,
    required this.category,
    required this.quantity,
  });

  double subtotal() {
    return price * quantity;
  }
}
```

### Worked example 2

```dart
void printInfo() {
  print('$name | $category | $price x $quantity = ${subtotal()}');
}
```

### Why method helps

المنتج نفسه يعرف يحسب subtotal بتاعه.

### Common mistake

تكتب subtotal logic في أماكن كتير بدل method واحدة.

### Question

إيه الفرق بين field و method؟

### Step-guided exercise - no solution

1. أضف method اسمها `subtotal` في Product.
2. أضف method اسمها `printInfo`.
3. استدعي `printInfo` من object.
4. غيّر quantity وشوف subtotal.

---

## Slide 26 - Basic encapsulation

### Simple definition

Encapsulation يعني منخليش أي قيمة غلط تدخل object بسهولة.

### Today version

هنستخدم getter/setter بشكل بسيط. لو السعر أو الكمية غلط، هنطبع warning فقط. مفيش exceptions النهارده.

### Worked example 1

```dart
class Product {
  double _price = 0;

  double get price {
    return _price;
  }

  set price(double value) {
    if (value <= 0) {
      print('Invalid price');
      return;
    }

    _price = value;
  }
}
```

### Worked example 2

```dart
class Product {
  int _quantity = 0;

  int get quantity {
    return _quantity;
  }

  set quantity(int value) {
    if (value < 0) {
      print('Invalid quantity');
      return;
    }

    _quantity = value;
  }
}
```

### Common mistake

تفتكر إن underscore `_price` معناه حاجة لازم تحفظها دلوقتي. دلوقتي افهمها كبوابة بسيطة لحماية التعديل.

### Question

ليه مينفعش product price يبقى `-100`؟

### Step-guided exercise - no solution

1. أضف setter للprice.
2. جرّب تدي price قيمة صحيحة.
3. جرّب تدي price قيمة سالبة.
4. خليه يطبع warning فقط.

---

## Slide 27 - Guided Build Part 1: hardcoded products

### Goal

نعمل 5-6 products بشكل hardcoded.

### Starter shape

```dart
final products = <Product>[
  Product(name: 'Laptop', price: 25000, category: 'electronics', quantity: 1),
  Product(name: 'Mouse', price: 350, category: 'electronics', quantity: 2),
];
```

### Your steps

1. Add 5+ products.
2. Use at least 2 categories.
3. Use different quantities.
4. Print every product with a loop.

### Question

ليه `List<Product>` أفضل من `List` بس؟

---

## Slide 28 - Guided Build Part 2: calculateTotal()

### Goal

نحسب total بتاع cart-like list.

### Function shape

```dart
double calculateTotal(List<Product> cart) {
  double total = 0;

  for (final product in cart) {
    total = total + product.subtotal();
  }

  return total;
}
```

### Important idea

`calculateTotal` returns a number. It should not only print.

### Question

ليه total function لازم ترجع `double`؟

### Step-guided exercise - no solution

1. اعمل cart list فيها 3 products.
2. ابعت cart لـ `calculateTotal`.
3. خزّن النتيجة في variable.
4. اطبع النتيجة من `main`.

---

## Slide 29 - Guided Build Part 3: searchByName()

### Goal

نبحث عن product بالاسم.

### Beginner-safe idea

بدل ما نرجع nullable product، هنرجع index. لو مش موجود نرجع `-1`.

```dart
int searchByName(List<Product> products, String query) {
  for (int index = 0; index < products.length; index++) {
    if (products[index].name.toLowerCase() == query.toLowerCase()) {
      return index;
    }
  }

  return -1;
}
```

### Use with if

```dart
final foundIndex = searchByName(products, 'Mouse');

if (foundIndex == -1) {
  print('Product not found');
} else {
  products[foundIndex].printInfo();
}
```

### Question

ليه استخدمنا `-1` كعلامة not found؟

### Step-guided exercise - no solution

1. اكتب search function.
2. جرّب تبحث عن product موجود.
3. جرّب تبحث عن product مش موجود.
4. استخدم `if` من Session 1 لطباعة النتيجة.

---

## Slide 30 - Guided Build Part 4: filterByCategory()

### Goal

نطلع products من category معينة.

```dart
List<Product> filterByCategory(List<Product> products, String category) {
  final filteredProducts = <Product>[];

  for (final product in products) {
    if (product.category.toLowerCase() == category.toLowerCase()) {
      filteredProducts.add(product);
    }
  }

  return filteredProducts;
}
```

### Question

ليه `filterByCategory` بترجع `List<Product>` مش product واحد؟

### Step-guided exercise - no solution

1. اعمل 2 categories على الأقل.
2. اكتب filter function.
3. اطبع filtered products.
4. جرّب category مش موجودة.

---

## Slide 31 - Debugging: infinite loop

### Symptom

Console بيطبع ومش بيقف.

### Cause

Condition never becomes false.

### Example

```dart
int quantity = 1;

while (quantity <= 3) {
  print(quantity);
}
```

### Fix idea

غيّر value اللي داخلة في condition.

### Question

إيه السطر الناقص في المثال؟

### Step-guided exercise - no solution

1. اكتب while loop فيها bug.
2. شغلها لحظة قصيرة ثم وقفها.
3. صلحها.
4. اكتب comment يشرح السبب.

---

## Slide 32 - Debugging: off-by-one

### Symptom

RangeError أو آخر item مش بيظهر.

### Cause

Index بدأ أو انتهى غلط.

### Example

```dart
for (int index = 0; index <= products.length; index++) {
  print(products[index]);
}
```

### Fix idea

Use `< products.length`.

### Question

ليه `products.length` نفسه مش index صالح؟

### Step-guided exercise - no solution

1. اعمل list فيها 3 items.
2. اطبع length.
3. اطبع indexes الصح في comments.
4. صلح loop boundary.

---

## Slide 33 - Debugging: void used when value needed

### Symptom

عايز تستخدم total لكن function مش بترجع value.

### Bad example

```dart
void calculateTotal(double price, int quantity) {
  print(price * quantity);
}
```

### Better direction

Function should return a number if code needs the result.

### Question

الجملة دي معناها إيه: `print` is for humans, `return` is for code؟

### Step-guided exercise - no solution

1. اكتب function بتطبع total فقط.
2. حاول تستخدم الناتج في variable.
3. حوّل function لترجع `double`.
4. اطبع من `main`.

---

## Slide 34 - Debugging: named parameter mismatch

### Symptom

Compile error عند function call.

### Cause

Function defined with named parameters but called positionally.

### Bad call

```dart
calculateLineTotal(350, 2);
```

### Correct direction

Use parameter names.

```dart
calculateLineTotal(price: 350, quantity: 2);
```

### Question

إزاي تعرف من function definition إن call لازم يبقى named؟

### Step-guided exercise - no solution

1. اكتب function named parameters.
2. استدعيها غلط positionally.
3. اقرأ error.
4. صلح call.

---

## Slide 35 - Debugging: List<dynamic> accidents

### Symptom

List فيها String و int و bool مع بعض.

### Cause

Empty list بدون type.

### Bad example

```dart
final cart = [];
cart.add('Mouse');
cart.add(350);
cart.add(true);
```

### Better direction

```dart
final cart = <Product>[];
```

### Question

ليه النوع مهم قبل ما نبدأ API و JSON؟

### Step-guided exercise - no solution

1. اعمل untyped empty list.
2. ضيف values مختلفة.
3. حوّلها typed list.
4. جرّب تضيف value غلط.

---

## Slide 36 - Debugging: Map key typo

### Symptom

Value مش بتظهر رغم إنها موجودة.

### Cause

Key spelling/case غلط.

### Example

```dart
final stock = <String, int>{
  'Mouse': 12,
};

print(stock['mouse']);
```

### Question

إيه الفرق بين `Mouse` و `mouse` بالنسبة للـ Map؟

### Step-guided exercise - no solution

1. اعمل Map stock.
2. اقرأ key صح.
3. اقرأ key غلط.
4. اطبع keys الموجودة.

---

## Slide 37 - Debugging: constructor argument order mistakes

### Problem

Positional constructor can confuse order.

### Bad direction

```dart
Product('Mouse', 2, 'electronics', 350);
```

### Better direction

```dart
Product(
  name: 'Mouse',
  price: 350,
  category: 'electronics',
  quantity: 2,
);
```

### Question

إزاي named parameters بتحميك من ترتيب غلط؟

### Step-guided exercise - no solution

1. اكتب object creation using named parameters.
2. غيّر ترتيب named arguments.
3. شوف الكود لسه readable ولا لا.
4. اكتب comment يشرح الميزة.

---

## Slide 38 - Cumulative Homework: Console Cart Total Calculator

### Build requirements

اعمل Dart console program فيه:

1. `Product` class.
2. Fields: `name`, `price`, `category`, `quantity`.
3. One default constructor with named parameters.
4. 5+ hardcoded products.
5. A product list.
6. A cart-like list.
7. `calculateTotal()` function.
8. `searchByName()` function.
9. `filterByCategory()` function.
10. Use `if` or `switch` from Session 1 inside search result logic.

### Input-driven option

لو شغال local VS Code:

- اقرأ search query من المستخدم باستخدام `stdin.readLineSync()`.
- اقرأ category من المستخدم.
- لو في parsing للأرقام استخدم safe fallback بسيط.

### DartPad option

لو DartPad:

- خلي search query hardcoded.
- خلي category hardcoded.

### No solutions here

اكتب الكود بنفسك. متعملش paste من guided build. ابني خطوة خطوة.

---

## Slide 39 - Before Next Session Checklist

قبل Session 3، تأكد إنك تقدر:

- تشرح `for` و `for-in` بجملة واحدة.
- تعرف سبب infinite loop.
- تعرف سبب off-by-one.
- تفرق بين `void` و return function.
- تفرق بين parameter و argument.
- تستخدم named parameters with `required`.
- تعمل `List<Product>`.
- تعمل `Map<String, int>` بسيط.
- تكتب class بسيطة.
- تعمل object من class.
- تستخدم constructor.
- تستخدم method لحساب subtotal.
- تشرح ليه `Product` class هتفيدنا في Flutter.

---

## Slide 40 - Summary

النهارده اتعلمنا:

- Loops بتخلينا نكرر بذكاء بدل copy/paste.
- `for` مناسب لما محتاج index أو counter.
- `for-in` مناسب لما محتاج item مباشرة.
- `while` و `do-while` بيعتمدوا على condition.
- `break` يوقف loop.
- `continue` يتخطى iteration.
- Functions بتخلي الكود reusable.
- `void` يعمل action بس مش بيرجع value.
- `return` بيرجع value للكود.
- `List` تخزن values كثيرة بالترتيب.
- `Map` تربط key بـ value.
- `class Product` تجمع بيانات وسلوك المنتج.

---

## Slide 41 - Vocabulary Quick Reference

| Term | Meaning | Official doc |
|---|---|---|
| loop | Repeats code more than once. | https://dart.dev/language/loops |
| iteration | One round inside a loop. | https://dart.dev/language/loops |
| counter | Variable used to count loop rounds. | https://dart.dev/language/loops |
| `for` | Loop with start, condition, and update. | https://dart.dev/language/loops |
| `for-in` | Loop through items directly. | https://dart.dev/language/loops |
| `while` | Repeats while condition is true. | https://dart.dev/language/loops |
| `do-while` | Runs once before checking condition. | https://dart.dev/language/loops |
| `break` | Stops the loop. | https://dart.dev/language/loops |
| `continue` | Skips current iteration. | https://dart.dev/language/loops |
| function | Reusable named block of code. | https://dart.dev/language/functions |
| `void` | Function returns no value. | https://dart.dev/language/functions |
| `return` | Gives a value back. | https://dart.dev/language/functions |
| parameter | Placeholder in function definition. | https://dart.dev/language/functions |
| argument | Real value passed to function call. | https://dart.dev/language/functions |
| positional parameter | Argument order matters. | https://dart.dev/language/functions |
| named parameter | Argument is sent by name. | https://dart.dev/language/functions |
| `required` | Named value must be provided. | https://dart.dev/language/functions |
| `List` | Ordered collection. | https://dart.dev/language/collections |
| index | Position inside List, starts at 0. | https://dart.dev/language/collections |
| `Map` | Key-value collection. | https://dart.dev/language/collections |
| typed collection | Collection with clear item type. | https://dart.dev/language/collections |
| class | Template for objects. | https://dart.dev/language/classes |
| object | Real instance from a class. | https://dart.dev/language/classes |
| field | Data inside object. | https://dart.dev/language/classes |
| constructor | Creates class instances. | https://dart.dev/language/constructors |
| method | Function inside class. | https://dart.dev/language/classes |
| encapsulation | Controlled access/change to data. | https://dart.dev/language/classes |
| getter | Reads a controlled field. | https://dart.dev/language/classes |
| setter | Changes a controlled field. | https://dart.dev/language/classes |

---

## Slide 42 - References / Resources

### Official Dart docs

- Dart Loops: https://dart.dev/language/loops
- Dart Functions: https://dart.dev/language/functions
- Dart Collections: https://dart.dev/language/collections
- Dart Classes: https://dart.dev/language/classes
- Dart Constructors: https://dart.dev/language/constructors
- Dart Language Overview: https://dart.dev/language

### Final app data source later

- DummyJSON Products: https://dummyjson.com/docs/products

### Course resources

- Flutter Diploma Beginner 12-Session Roadmap, uploaded project file.
- Full Detailed Beginner 12-Session E-commerce Delivery Plan, uploaded project file.
- Flutter for Beginners PDF, secondary historical resource. Do not copy old syntax blindly.

---

## Final self-check question

اكتب بجملة واحدة: Session 2 بتخدم إيه في Final E-commerce app؟
