# Session 2 — Loops + Functions + Collections + OOP Part 1
## دليل الطالب الشامل | Flutter Beginner Diploma — E-commerce Track

---

## Slide 1 — Cover

**Session 2 من 12**
**Loops + Functions + Collections (List & Map) + OOP Part 1**

المدة: 4 ساعات (ممكن تمتد لـ 5 لو احتجنا)

النهاردة بنبني أول نسخة من **"عقل المتجر" (Store Brain)** — برنامج Console بيمثّل المنتجات، ويحسب الإجمالي، ويبحث، ويفلتر — وده هيبقى الأساس اللي هنبني عليه أول Screen في Flutter بعد كده.

المشروع الأساسي طول الدبلومة: **تطبيق E-commerce واحد** بيكبر معانا Session بعد Session، من Dart في الـ Console لحد Flutter كامل مع DummyJSON API.

---

## Slide 2 — Recap: حل واجب Session 1 مع بعض

مش هنعمل Quiz. هنفتح واجب Session 1 مع بعض ونحله سوا على الشاشة، وأنا هسأل أسئلة سريعة أثناء الحل عشان أتأكد كل حد فاهم قبل ما نكمل.

**اللي المفروض يكون معانا فاهمينه كويس من Session 1 قبل ما نبدأ:**

- الفرق بين **value** و **variable**.
- الأنواع الأساسية: `String` / `int` / `double` / `bool`.
- الفرق بين `var` و `final` و `const`.
- قراءة وكتابة `if` / `else if` / `else`.
- عمليات المقارنة `==` `!=` `>` `<` `>=` `<=` والعمليات المنطقية `&&` `||` `!`.
- الفرق بين `=` (تعيين قيمة) و `==` (مقارنة) — أشهر غلطة في Session 1.

**لو حد حاسس إنه مش متذكر حاجة من دول كويس، قولّي دلوقتي قبل ما نكمل — النهاردة هنبني فوق الأساس ده مباشرة.**

---

## Slide 3 — How I Am

**عبدالله مصطفى الربيعي**
Flutter Developer & Instructor — خبرة 3+ سنين في تطبيقات إنتاجية (Enterprise, HR, Medical, B2B)

تقدر تتابعني وتتواصل معايا من هنا:

- Telegram: https://t.me/abdallh_mostafa
- LinkedIn: https://www.linkedin.com/in/abdallh-mostafa-elrabiey/
- Portfolio: https://abdallh-mostafa-portfolio.web.app/
- Instagram: https://www.instagram.com/abdallh_elrabiey/

---

## Slide 4 — Course Roadmap (12-Session E-commerce Track)

| # | Session | الحالة |
|---|---|---|
| 1 | Dart Flow + Variables + Conditions | **تم ✅** |
| 2 | **Loops + Functions + Collections + OOP Part 1** | **إحنا هنا 👈** |
| 3 | OOP Part 2 + Null Safety + Exceptions + Async | جاي |
| 4 | Flutter Structure + Widget Tree + Stateless/Stateful + setState | جاي |
| 5 | Layouts + Constraints + Responsive UI | جاي |
| 6 | Inspector + Themes + Assets + pub.dev + Git Basics | جاي |
| 7 | Lists + Grids + Navigation + Passing Data | جاي |
| 8 | UI Components + Animations + Checkout Form + dispose | جاي |
| 9 | State Management: Provider + SharedPreferences | جاي |
| 10 | Beginner MVC + Models + JSON | جاي |
| 11 | API + Dio + CRUD + initState + Provider Integration | جاي |
| 12 | Final Integration + GitHub Delivery + Demo | جاي |

كل حاجة بنتعلمها هتتصب في تطبيق واحد: **E-commerce App** فيه Onboarding + Auth بسيط + Products (من DummyJSON) + Details + Cart + Checkout + Theme بسيط.

---

## Slide 5 — Session Format (شكل الـ 4 ساعات)

| الوقت | النشاط |
|---|---|
| 0:00 - 0:15 | Recap + سؤال سريع |
| 0:15 - 0:45 | المشكلة + السبب + الصورة الذهنية |
| 0:45 - 1:50 | بناء عملي (Guided Live Coding) مع بعض |
| 1:50 - 2:05 | Break |
| 2:05 - 3:15 | تمرين الطالب (تطبيق منفرد، من غير نسخ) |
| 3:15 - 3:45 | Debugging + Refactor |
| 3:45 - 4:00 | ملخص + الواجب + المراجع |

---

## Slide 6 — What You Learn Today

بنهاية النهاردة هتقدر:

- تكتب `for` / `while` / `do-while` / `for-in` وتفهم امتى تستخدم كل واحدة.
- تستخدم `break` و `continue` صح.
- تكتب Function بترجع قيمة (`return`) وFunction من غير رجوع قيمة (`void`).
- تفرّق بين **positional parameters** و **named parameters** و **required parameters**.
- تستخدم `List` و `Map` بشكل Typed صح (مش `dynamic`).
- تعمل أول `class` بتاعك، وتفهم الفرق بين الـ **Class** والـ **Object**.
- تكتب Constructor بـ named parameters، و Method جوه الـ Class، ومبدأ بسيط لـ **Encapsulation**.

**الناتج النهائي للسيشن (End-of-Session Output):**
برنامج Console اسمه **"Store Brain"** — فيه `Product` class حقيقي، Lists من المنتجات، Functions لحساب الإجمالي والبحث والفلترة، وبداية شكل الـ Cart.

---

# القسم الأول: Loops

## Slide 7 — ليه محتاجين Loops؟ (المشكلة)

### الأساس (Base Ground)

تخيل عندك 6 منتجات في المتجر، وعايز تطبعهم كلهم على الشاشة. من غير Loop هتكتب `print()` ست مرات، سطر لكل منتج. لو المتجر بقى فيه 200 منتج؟ هتكتب 200 سطر؟ وكل مرة تضيف منتج جديد هترجع تكتب سطر جديد بإيدك.

**Loop = طريقة نقول بيها لـ Dart: "كرر السطر/الأسطر دي X مرة، أو لحد ما شرط معيّن يبقى غلط"، من غير ما نكتب نفس الكود يدويًا.**

ده أهم مبدأ في البرمجة كلها: **لو بتكرر نفس الكود، فيه حاجة غلط.**

### مثال 1 — قبل الحل (بدون Loop)

```dart
void main() {
  print('Wireless Mouse - 250 EGP');
  print('Mechanical Keyboard - 950 EGP');
  print('Cotton T-Shirt - 180 EGP');
  print('Leather Wallet - 320 EGP');
  print('Running Shoes - 750 EGP');
  print('Desk Lamp - 220 EGP');
}
```

كل سطر منسوخ من اللي قبله وبس القيم اتغيرت. ده بالظبط اللي هنحله بالـ Loop.

### مثال 2 — بعد الحل (فكرة عامة)

```dart
List<String> productNames = [
  'Wireless Mouse', 'Mechanical Keyboard', 'Cotton T-Shirt',
  'Leather Wallet', 'Running Shoes', 'Desk Lamp',
];

for (var name in productNames) {
  print(name);
}
```

نفس النتيجة، لكن لو زودنا منتج في الـ List، الـ Loop هيطبعه تلقائي من غير ما نلمس أي سطر تاني. (هنشرح `List` بالتفصيل بعدين في السيشن، دلوقتي بس شايف ليه محتاجينها مع Loop).

### سؤال

لو عندك 500 منتج وعايز تطبعهم كلهم، هتحتاج تكتب 500 سطر `print`؟ ليه/ليه لأ؟

---

## Slide 8 — for loop

### الأساس (Base Ground)

`for` loop بتتفق فيها على 3 حاجات من الأول: (1) نبدأ منين، (2) نكمل لحد إمتى، (3) نتحرك إزاي كل مرة. ده أنسب Loop لما تكون عارف بالظبط عدد المرات (أو عندك List عايز تمشي عليها برقم).

**الصورة الذهنية:** زي عداد بيعد من رقم لرقم، وكل ما يعد بيعمل حاجة، وبيوقف لما يوصل للحد اللي انت حددته.

### مثال 1 — عداد بسيط

```dart
void main() {
  for (int i = 1; i <= 5; i++) {
    print('Counting: $i');
  }
}
```

- `int i = 1` → نقطة البداية (initialization) — بتتنفذ مرة واحدة بس.
- `i <= 5` → الشرط (condition) — طالما `true`، الـ Loop بيكمل.
- `i++` → الخطوة (increment) — بتتنفذ في آخر كل دورة.

### مثال 2 — استخدام for على List بالـ index

```dart
void main() {
  List<String> categories = ['Electronics', 'Clothing', 'Accessories', 'Home'];

  for (int i = 0; i < categories.length; i++) {
    print('Category ${i + 1}: ${categories[i]}');
  }
}
```

هنا استخدمنا `categories.length` بدل ما نكتب رقم ثابت — لو الـ List اتغيرت الـ Loop بيتأقلم لوحده.

### أخطاء شائعة (Common Mistakes)

- كتابة `i <= categories.length` بدل `i < categories.length` → بيدّي **RangeError** (off-by-one bug) لأن آخر index هو `length - 1`.
- نسيان `i++` → الـ Loop عمره ما بيوقف (**infinite loop**).
- استخدام نفس اسم المتغير `i` مرتين جوه نفس الـ scope.

### سؤال

لو عندك List فيها 6 عناصر، آخر index فيها رقم كام؟ ولو كتبت `i <= 6` هيحصل إيه بالظبط؟

### تمرين موجّه (بدون حل)

1. اعمل `List<String>` فيها أسماء 5 منتجات من عندك.
2. اطبع كل منتج باستخدام `for` classic loop (بالـ index).
3. عدّل الكود عشان يطبع رقم ترتيب المنتج جنب اسمه، يعني "Product 1: ..." لحد "Product 5: ...".

---

## Slide 9 — while & do-while

### الأساس (Base Ground)

`while` بتستخدمها لما **مش عارف بالظبط هتكرر كام مرة**، بس عارف الشرط اللي هيوقفك. الـ Loop بيتشيّك على الشرط **قبل** ما ينفذ أي حاجة — لو الشرط غلط من الأول، الجسم مش هيتنفذ ولا مرة.

`do-while` هو نفس الفكرة، لكن بيتشيّك على الشرط **بعد** ما ينفذ الجسم مرة واحدة على الأقل — يعني هيتنفذ أكيد مرة واحدة حتى لو الشرط غلط.

### مثال 1 — while

```dart
void main() {
  int stock = 5;

  while (stock > 0) {
    print('Selling one unit, remaining: $stock');
    stock--;
  }

  print('Out of stock!');
}
```

### مثال 2 — do-while

```dart
void main() {
  int attempts = 0;

  do {
    print('Trying to connect to store server... attempt ${attempts + 1}');
    attempts++;
  } while (attempts < 3);
}
```

هنا الجسم اتنفذ الأول، وبعدين اتشاف الشرط. لو حبينا نتأكد إن حاجة تحصل **مرة واحدة على الأقل** (زي أول محاولة اتصال)، `do-while` مناسبة أكتر من `while`.

### أخطاء شائعة (Common Mistakes)

- نسيان تعديل المتغير اللي بيتحكم في الشرط (`stock--` أو `attempts++`) → **infinite loop**.
- استخدام `while` لما تكون عارف عدد التكرارات بالظبط — `for` أنضف في الحالة دي.
- الخلط بين `while` و `do-while` لما تحتاج تنفيذ مضمون أول مرة.

### سؤال

إيه الفرق العملي بين `while` و `do-while` لو الشرط غلط من الأول؟

### تمرين موجّه (بدون حل)

1. اعمل متغير `int cartItemsCount = 3;`
2. استخدم `while` عشان "تفضي" الـ Cart: كل مرة تطبع "Removing item, left: X" وتنقص العدد واحد.
3. لما يوصل صفر اطبع "Cart is empty".

---

## Slide 10 — for-in loop

### الأساس (Base Ground)

`for-in` مصممة خصيصًا للمشي على عناصر **Collection** (زي `List`) من غير ما تتعامل مع الـ index خالص. مفيش `i = 0` ولا `i++` ولا شرط — بس بتقول "لكل عنصر جوه القائمة دي، اعمل كذا".

**الصورة الذهنية:** زي ما تاخد كل قطعة من صندوق واحدة واحدة، من غير ما تعد القطع بنفسك.

### مثال 1 — for-in على List من الأسماء

```dart
void main() {
  List<String> productNames = [
    'Wireless Mouse', 'Cotton T-Shirt', 'Desk Lamp',
  ];

  for (var name in productNames) {
    print('Product: $name');
  }
}
```

### مثال 2 — for-in على List من الأرقام (استخدام عملي: حساب إجمالي)

```dart
void main() {
  List<double> prices = [250, 950, 180, 320];
  double total = 0;

  for (var price in prices) {
    total += price;
  }

  print('Total: $total EGP');
}
```

### أخطاء شائعة (Common Mistakes)

- محاولة تستخدم index جوه `for-in` (زي `productNames[i]`) وهي مصممة أصلًا عشان تشيلك من الحاجة دي.
- تسمية المتغير بنفس اسم الـ List نفسها فيحصل لبس.
- استخدام `for-in` لما تكون فعلًا محتاج رقم الـ index (هنا `for` classic أنسب).

### سؤال

امتى تختار `for-in` بدل `for` classic؟ وامتى العكس؟

### تمرين موجّه (بدون حل)

1. اعمل `List<double> prices` فيها أسعار 5 منتجات.
2. استخدم `for-in` عشان تحسب **متوسط السعر** (Total ÷ عدد العناصر — استخدم `prices.length`).
3. اطبع النتيجة بجملة واضحة زي "Average price: X EGP".

---

## Slide 11 — break & continue

### الأساس (Base Ground)

- `break` → بيوقف الـ Loop كله فورًا ويطلع منه، حتى لو لسه فيه عناصر متبقية.
- `continue` → بيتخطى العنصر الحالي بس، ويكمل للعنصر اللي بعده جوه نفس الـ Loop.

**الصورة الذهنية:** `break` = "قفل الباب وامشي"، `continue` = "سيب الخطوة دي وكمل اللي بعدها".

### مثال 1 — break: وقف البحث لما تلاقي المنتج

```dart
void main() {
  List<String> productNames = ['Mouse', 'Keyboard', 'Shoes', 'Lamp'];

  for (var name in productNames) {
    if (name == 'Shoes') {
      print('Found it: $name');
      break;
    }
    print('Checking: $name');
  }
}
```

لاحظ إن "Lamp" عمره ما اتطبع — لأن الـ Loop وقف تمامًا لما لقى "Shoes".

### مثال 2 — continue: تخطي المنتجات اللي خلصت من المخزون

```dart
void main() {
  List<int> stockLevels = [5, 0, 3, 0, 8];

  for (var stock in stockLevels) {
    if (stock == 0) {
      continue;
    }
    print('Available stock: $stock');
  }
}
```

هنا "0" اتخطى مرتين، لكن الـ Loop كمل شغله على باقي العناصر — عكس `break`.

### أخطاء شائعة (Common Mistakes)

- استخدام `break` وانت في الحقيقة عايز `continue` (بتفوّت باقي العناصر غلط).
- نسيان إن `break` بيوقف **أقرب Loop** بس، مش كل الـ Loops لو فيه Loop جوه Loop.
- حط `continue` أو `break` من غير شرط `if` بيحكمها — بيبقى الكود بلا معنى.

### سؤال

إيه اللي هيحصل لو استخدمنا `break` بدل `continue` في مثال المخزون؟

### تمرين موجّه (بدون حل)

1. اعمل `List<String>` فيها أسماء منتجات، وحط قيمة `'DISCONTINUED'` في نص القائمة.
2. اطبع كل المنتجات، لكن لما توصل لـ `'DISCONTINUED'` وقف الطباعة تمامًا باستخدام `break`.
3. (تمرين إضافي) بدّل الكود يستخدم `continue` بدل `break` وشوف الفرق في الناتج.

---

# القسم الثاني: Functions

## Slide 12 — ليه محتاجين Functions؟ + void functions

### الأساس (Base Ground)

دلوقتي عندنا Loop بيحسب إجمالي أسعار المنتجات. لو احتجنا نحسب الإجمالي ده في 3 أماكن مختلفة من البرنامج (مرة للـ Store كله، مرة للـ Cart، مرة لفئة معينة)، هننسخ نفس أسطر الـ Loop 3 مرات؟ نفس مشكلة الـ print المتكررة من الأول، بس دلوقتي بمنطق كامل مش بس سطر واحد.

**Function = كتلة كود ليها اسم، تقدر تناديها (call) من أي مكان في البرنامج بدل ما تنسخها.**

- **Function اسمها الوصفي** بيوضح شغلها من غير ما تقرأ جواها (`calculateTotal`, `printAllProducts`).
- **Function signature** = اسمها + الـ parameters بتاعتها + نوع اللي بترجعه.
- **Function body** = الكود جوه الأقواس `{ }`.
- **Function call** = المكان اللي بتنادي فيه الـ function باسمها.

**`void` function** = Function مالهاش نتيجة بترجعها لحد تاني، هي بس بتعمل حاجة (زي `print`) وخلاص.

### مثال 1 — أبسط void function

```dart
void greetCustomer() {
  print('Welcome to our store!');
}

void main() {
  greetCustomer();
  greetCustomer();
}
```

لاحظ إننا كتبنا الجسم مرة واحدة، ونادينا عليها مرتين. لو غيرنا رسالة الترحيب، بنغيرها في مكان واحد بس.

### مثال 2 — void function باستخدامنا الفعلي: طباعة كل المنتجات

```dart
void printAllProducts(List<String> productNames) {
  for (var name in productNames) {
    print(name);
  }
}

void main() {
  List<String> products = ['Mouse', 'Keyboard', 'Shoes'];
  printAllProducts(products);
}
```

هنا حولنا الـ Loop اللي كتبناه قبل كده لـ Function كاملة، جاهزة نناديها من أي مكان في "عقل المتجر".

### أخطاء شائعة (Common Mistakes)

- محاولة تستخدم نتيجة `void` function كأنها بترجع قيمة (`var x = printAllProducts(...)`) → خطأ.
- نسيان الأقواس `()` عند نداء الـ function.
- تكرار كتابة نفس منطق الـ function بدل ما تناديها.

### سؤال

لو عندك Function اسمها `printAllProducts`، هل تقدر تحط نتيجتها في متغير زي `var result = printAllProducts(products);`؟ ليه؟

---

## Slide 13 — Return functions & return type

### الأساس (Base Ground)

مش كل Function بس بتـ"عمل" حاجة (زي الطباعة) — بعضها بيـ"يحسب" حاجة وترجعها للي ناداها عشان يستخدمها. دي بتستخدم كلمة `return`، ولازم تحدد **نوع القيمة اللي هترجعها** بدل `void`.

**الصورة الذهنية:** Function من نوع `void` = آلة بتنفّذ أمر وتسكت. Function بترجع قيمة = آلة بتاخد مدخلات وتطلعلك نتيجة تقدر تمسكها وتستخدمها.

### مثال 1 — أبسط return function

```dart
double addTax(double price) {
  return price * 1.14;
}

void main() {
  double priceWithTax = addTax(250);
  print(priceWithTax);
}
```

- `double` قبل اسم الـ function = نوع القيمة اللي هترجعها.
- `return` = الكلمة اللي بترجّع القيمة وتقفل تنفيذ الـ function فورًا.

### مثال 2 — استخدامنا الفعلي: حساب إجمالي المنتجات

```dart
double calculateTotal(List<double> prices) {
  double total = 0;
  for (var price in prices) {
    total += price;
  }
  return total;
}

void main() {
  List<double> prices = [250, 950, 180, 320];
  double storeTotal = calculateTotal(prices);
  print('Store total: $storeTotal EGP');
}
```

### أخطاء شائعة (Common Mistakes)

- كتابة `void` للـ function وبرضو محاولة تعمل `return total;` → خطأ (a value of type 'X' can't be returned from a void function).
- نسيان `return` خالص → الـ function ترجع `null` أو بتدي خطأ لو النوع مش nullable.
- كتابة كود بعد `return` — الكود ده عمره ما هيتنفذ (Dead code) لأن `return` بيقفل الـ function فورًا.

### سؤال

إيه اللي هيحصل لو كتبت `void calculateTotal(...)` بدل `double calculateTotal(...)` وبرضو حطيت `return total;` جواها؟

### تمرين موجّه (بدون حل)

1. اكتب Function اسمها `calculateAverage` بتاخد `List<double> prices` وترجع `double` هو متوسط الأسعار.
2. ناديها من جوه `main()` واطبع النتيجة.

---

## Slide 14 — Parameters vs Arguments + Positional Parameters

### الأساس (Base Ground)

- **Parameter** = الاسم اللي بتكتبه جوه تعريف الـ Function نفسها (زي `String name` في `void greet(String name)`) — ده مجرد "مكان فاضي" بننتظر نملأه.
- **Argument** = القيمة الحقيقية اللي بتبعتها لما بتنادي الـ Function (زي `greet('Ahmed')` — هنا `'Ahmed'` هو الـ argument).

**Positional parameters** = الترتيب هو اللي بيحدد إيه بيروح لمين. أول قيمة تبعتها بتاخدها أول parameter، وهكذا.

### مثال 1 — Positional parameters بسيطة

```dart
void printProduct(String name, double price) {
  print('$name costs $price EGP');
}

void main() {
  printProduct('Mouse', 250);
}
```

لو بدّلنا الترتيب `printProduct(250, 'Mouse')` هيدّي خطأ لأن النوع مش متطابق (`price` المفروض `double` مش `String`).

### مثال 2 — خطورة الترتيب لما الأنواع متشابهة

```dart
void addProduct(String name, String category) {
  print('Added $name to category $category');
}

void main() {
  addProduct('Mouse', 'Electronics');   // صح
  addProduct('Electronics', 'Mouse');   // بيتنفذ برضو! بس المعنى غلط تمامًا
}
```

هنا المشكلة إن الاتنين `String`، فـ Dart مش هيوقفك لو بدّلت الترتيب غلط — ده بالظبط اللي هيحلّه الـ named parameters في السلايد الجاي.

### أخطاء شائعة (Common Mistakes)

- تبديل ترتيب الـ arguments وهم من نفس النوع (`String, String`) — بيتنفذ من غير خطأ لكن المعنى غلط.
- نسيان argument مطلوب → خطأ "not enough positional arguments".
- بعت argument زيادة عن عدد الـ parameters المعرّفة.

### سؤال

ليه ترتيب الـ positional parameters بيبقى خطر لما يكون فيه أكتر من parameter من نفس الـ Type؟

---

## Slide 15 — Named & Required Parameters

### الأساس (Base Ground)

**Named parameters** بتخليك تكتب اسم الـ parameter عند النداء، مش بس القيمة — يعني الترتيب مبقاش مهم خالص، والكود بقى أوضح لأي حد يقراه.

في Dart، الـ named parameters بتتحط جوه أقواس معقوفة `{ }` في تعريف الـ Function، وأي واحد منهم تقدر تخليه **إجباري** بكلمة `required` — يعني مينفعش تنادي الـ Function من غيره.

**Named parameters ممكن كمان ياخدوا قيمة افتراضية (Default value)** لو مش `required`، يعني لو محدش بعت قيمة، بتستخدم القيمة الافتراضية دي تلقائيًا — هنستخدم الفكرة دي أكتر لما نحتاجها فعليًا في Session جاية.

### مثال 1 — named parameters بسيطة

```dart
void addProduct({required String name, required String category}) {
  print('Added $name to category $category');
}

void main() {
  addProduct(name: 'Mouse', category: 'Electronics');
  addProduct(category: 'Electronics', name: 'Mouse'); // نفس النتيجة! الترتيب مبقاش مهم
}
```

لاحظ إن الاستدعاء التاني بترتيب مختلف عطى نفس النتيجة بالظبط — لأن كل قيمة معمولها Label بالاسم بتاعها.

### مثال 2 — الفرق بين required وغير required

```dart
void printProduct({required String name, required double price, String note = 'No note'}) {
  print('$name - $price EGP - $note');
}

void main() {
  printProduct(name: 'Mouse', price: 250);
  printProduct(name: 'Keyboard', price: 950, note: 'Best seller');
}
```

`name` و`price` لازم تتبعت دايمًا (`required`). `note` اختيارية وليها قيمة افتراضية `'No note'` لو محدش حددها.

### أخطاء شائعة (Common Mistakes)

- نسيان اسم الـ parameter عند النداء (`addProduct('Mouse', 'Electronics')` بدل `addProduct(name: 'Mouse', category: 'Electronics')`) → خطأ.
- نسيان `required` parameter عند النداء → "The named parameter 'X' is required".
- الخلط بين `{ }` (named) و`( )` العادية (positional) في تعريف الـ Function.

### سؤال

لو عندك `required` parameter، هل ممكن تنادي الـ Function من غيره؟ ليه ده مهم لما نبني `Product` class بعد شوية؟

### تمرين موجّه (بدون حل)

1. اكتب Function اسمها `searchByName` بتاخد `{required List<String> products, required String keyword}` وترجع `List<String>` فيها بس الأسماء اللي فيها الـ keyword.
2. (تلميح: هتحتاج `for-in` + `if` + `.contains()` جوها — استخدم اللي اتعلمناه في Session 1 مع الجديد).
3. ناديها من `main()` بأسماء parameters واضحة، مش بالترتيب.

---

# القسم الثالث: Collections — List & Map

## Slide 16 — List

### الأساس (Base Ground)

استخدمنا `List` كذا مرة قبل كده في السيشن من غير ما نشرحها بالتفصيل — دلوقتي وقتها. `List` = قائمة مرتبة من القيم، كل قيمة ليها **index** (رقم ترتيبها) بيبدأ من **صفر**.

**Typed List** يعني بتحدد نوع العناصر جوه القائمة `<...>`، زي `List<String>` أو `List<double>`. ده مهم جدًا: لو كتبت `List` من غير نوع محدد، Dart بيفترض `List<dynamic>` — يعني أي نوع ممكن يدخل جواها، وده بيفتح الباب لأخطاء وقت التشغيل (Runtime) بدل ما Dart يوقفك وانت لسه بتكتب الكود.

### مثال 1 — إنشاء واستخدام List

```dart
void main() {
  List<String> categories = ['Electronics', 'Clothing', 'Accessories'];

  print(categories.length);      // 3
  print(categories[0]);          // Electronics
  categories.add('Home');        // إضافة عنصر جديد
  print(categories);             // [Electronics, Clothing, Accessories, Home]
}
```

- `.length` → عدد العناصر.
- `[index]` → الوصول لعنصر معين.
- `.add()` → إضافة عنصر في الآخر.

### مثال 2 — خطورة List<dynamic>

```dart
void main() {
  var mixedList = ['Mouse', 250, true, 'Keyboard'];  // List<dynamic> تلقائيًا!

  for (var item in mixedList) {
    print(item.toUpperCase());  // بينفع بس مع String... هنشوف اللي بيحصل تحت
  }
}
```

الكود ده هيتنفذ لحد ما يوصل لعنصر مش `String` (زي الرقم `250` أو `true`) وهيدّي **Runtime Error** لأن `.toUpperCase()` مش موجودة على `int` أو `bool`. لو كنا كتبنا `List<String>` من الأول، Dart كان هيمنعنا من إضافة `250` أو `true` جوه القائمة أصلًا، وقت الكتابة مش وقت التشغيل.

### أخطاء شائعة (Common Mistakes)

- استخدام `[index]` بـ index أكبر من `length - 1` → **RangeError**.
- نسيان تحديد النوع `<Type>` فتتحول القائمة لـ `dynamic` بدون قصد.
- استخدام `.add()` على قائمة معمولة بـ `final` لكن بتغيّر نوعها بالكامل بدل إضافة عنصر (لسه هنشرح `final` مع Lists في الجلسات الجاية عمقً أكتر).

### سؤال

لو عندك `List<String> names` فيها 4 عناصر، إيه أعلى رقم index تقدر تستخدمه من غير Error؟

### تمرين موجّه (بدون حل)

1. اعمل `List<double> prices` فيها أسعار 5 منتجات.
2. استخدم `.add()` عشان تضيف سعر منتج سادس.
3. اطبع `.length` بتاع القائمة قبل وبعد الإضافة.

---

## Slide 17 — Map

### الأساس (Base Ground)

`List` بتوصلك للعنصر برقم index. لكن إيه لو عايز توصل لقيمة بـ **اسم** واضح بدل رقم؟ مثلاً: عايز تعرف سعر "mouse" على طول من غير ما تدور عليه بـ Loop في كل القائمة.

**`Map` = مجموعة من أزواج (Key → Value)، كل Key فريد وبيوديك على طول للـ Value بتاعته، من غير ما تحتاج تلف على كل القائمة.**

**الصورة الذهنية:** `List` زي رف فيه صناديق مرقّمة، لازم تعرف رقم الصندوق. `Map` زي دولاب فيه أدراج مكتوب عليها اسم واضح — بتفتح الدرج باسمه على طول.

### مثال 1 — إنشاء واستخدام Map

```dart
void main() {
  Map<String, double> priceList = {
    'mouse': 250,
    'keyboard': 950,
    'tshirt': 180,
  };

  print(priceList['mouse']);   // 250.0 — وصول مباشر، من غير Loop!
  priceList['lamp'] = 220;     // إضافة زوج جديد
  print(priceList);
}
```

- `Map<String, double>` → النوع الأول للـ Key، النوع التاني للـ Value.
- `map['key']` → وصول مباشر بالاسم.
- `map['newKey'] = value` → إضافة أو تعديل.

### مثال 2 — استخدامنا الفعلي: التلقيط على كل عناصر الـ Map

```dart
void main() {
  Map<String, String> categoryIcon = {
    'Electronics': '🔌',
    'Clothing': '👕',
    'Accessories': '👜',
    'Home': '🏠',
  };

  for (var entry in categoryIcon.entries) {
    print('${entry.key} ${entry.value}');
  }
}
```

`.entries` بتديك كل زوج Key-Value عشان تلف عليهم بـ `for-in`. `entry.key` و `entry.value` بيوصلوك للاسم والقيمة في كل دورة.

### أخطاء شائعة (Common Mistakes)

- الخطأ الإملائي في الـ Key (`priceList['Mouse']` بحرف كبير بدل `'mouse'`) — الـ Map مش هيديلك Error، هيرجعلك ببساطة **قيمة فاضية (null)** بصمت، وده أخطر من Error واضح لأنك ممكن ماتلاحظش. (هنحل المشكلة دي صح مع **Null Safety** في Session 3).
- محاولة الوصول لـ Key مش موجود أصلًا في الـ Map.
- الخلط بين `List` (لما تحتاج ترتيب وIndex) و `Map` (لما تحتاج بحث سريع باسم).

### سؤال

إيه الفرق العملي بين `List` و `Map` من ناحية إزاي بتوصل للقيمة؟ امتى تختار كل واحدة؟

### تمرين موجّه (بدون حل)

1. اعمل `Map<String, int>` اسمها `stockByCategory` فيها 4 فئات وعدد القطع المتوفرة لكل واحدة.
2. اطبع قيمة فئة واحدة بالوصول المباشر (`map['key']`).
3. استخدم `.entries` مع `for-in` عشان تطبع كل الفئات وكمياتها.

---

# القسم الرابع: OOP Part 1 — Class & Object

## Slide 18 — ليه محتاجين OOP؟ (Class & Object)

### الأساس (Base Ground)

لحد دلوقتي، بيانات كل منتج كانت متفرقة في Lists منفصلة: `List<String> names`, `List<double> prices`, `List<String> categories`. المشكلة: إزاي تتأكد إن العنصر رقم 3 في كل القوائم دي بيتكلم عن **نفس المنتج بالظبط**؟ لو غلطت وضفت اسم في مكان وسعر في مكان تاني بترتيب مختلف، هتبوظ البيانات كلها من غير ما تاخد Error.

**الحل: نجمع كل بيانات المنتج الواحد (اسم، سعر، فئة، كمية) في "قالب" واحد اسمه Class.**

- **Class** = القالب أو التصميم (Blueprint) — بيوصف "شكل" المنتج بشكل عام، من غير قيم حقيقية.
- **Object** = نسخة حقيقية اتعملت من الـ Class ده، وليها قيم فعلية.

**الصورة الذهنية:** الـ Class زي "قالب الكحك" — شكل واحد. الـ Object زي "كل قطعة كحك" اتعملت من نفس القالب لكن بمكونات مختلفة (نوع الحشو، الحجم).

### مثال 1 — بدون Class (المشكلة)

```dart
void main() {
  List<String> names = ['Mouse', 'Keyboard'];
  List<double> prices = [250, 950];
  List<String> categories = ['Electronics', 'Electronics'];
  // لو حصل خطأ في الترتيب هنا، البيانات كلها هتتلخبط ومحدش هيلاحظ
}
```

### مثال 2 — مع Class (الحل، هنبنيه بالتفصيل في السلايد الجاي)

```dart
Product mouse = Product(name: 'Mouse', price: 250, category: 'Electronics', quantity: 40);
print(mouse.name);
```

هنا كل بيانات المنتج مربوطة مع بعضها جوه Object واحد اسمه `mouse` — مستحيل تتلخبط.

### سؤال

إيه المشكلة اللي ممكن تحصل لو خزّنا بيانات المنتج الواحد في 4 Lists منفصلة بدل Class واحدة؟

---

## Slide 19 — Fields & Constructor

### الأساس (Base Ground)

- **Fields (أو Properties)** = المتغيرات اللي جوه الـ Class، بتمثّل بيانات كل Object (زي `name`, `price`, `category`, `quantity`).
- **Constructor** = Function خاصة بتتنفذ تلقائيًا لما تعمل Object جديد بـ Class معينة — شغلها إنها "تملأ" الـ Fields بالقيم اللي انت بعتها.

هنستخدم Constructor بـ **named required parameters** (بالظبط زي اللي اتعلمناه في الـ Functions) — ده بيخلي إنشاء أي `Product` واضح جدًا ومستحيل تتلخبط فيه، ومينفعش تعمل `Product` من غير ما تدّي كل بياناته.

### مثال 1 — تعريف Class بسيطة بـ constructor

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

`this.name` معناها "خد القيمة اللي جايالك واحطها في الـ field اسمها name بتاعة الـ Object ده".

### مثال 2 — إنشاء Objects من نفس الـ Class

```dart
void main() {
  Product mouse = Product(
    name: 'Wireless Mouse',
    price: 250,
    category: 'Electronics',
    quantity: 40,
  );

  Product tshirt = Product(
    name: 'Cotton T-Shirt',
    price: 180,
    category: 'Clothing',
    quantity: 60,
  );

  print(mouse.name);     // Wireless Mouse
  print(tshirt.price);   // 180.0
}
```

نفس الـ Class، Objects مختلفة بقيم مختلفة — ده جوهر الـ OOP.

### أخطاء شائعة (Common Mistakes)

- نسيان `required` field عند إنشاء Object جديد → Dart هيوقفك بـ Error وقت الكتابة (وده أحسن من إنه يسيبك تعمل منتج ناقص بيانات).
- الخلط بين اسم الـ Class (`Product` بحرف كبير) واسم الـ Object (`mouse` بحرف صغير).
- تبديل ترتيب الـ arguments عند النداء لو نسيت تستخدم أسماء الـ named parameters — هنا تحديدًا ليه استخدمنا Named Parameters من الأول بدل Positional، عشان نمنع بالظبط المشكلة دي.

### سؤال

لو الـ Constructor كان شغال بـ positional parameters بدل named، إيه المشكلة اللي ممكن تحصل لو غلطنا في ترتيب `price` و`quantity` (الاتنين أرقام)؟

### تمرين موجّه (بدون حل)

1. اعمل Class اسمها `Product` بنفس الـ Fields الأربعة اللي فوق.
2. اعمل 3 Objects مختلفين منها بقيم حقيقية.
3. اطبع بيانات كل Object باستخدام `print()` و dot notation (`product.name` وهكذا).

---

## Slide 20 — Methods

### الأساس (Base Ground)

**Method** = Function لكن **جوه الـ Class**، بتوصف "حاجة يقدر الـ Object يعملها". الفرق عن Function عادية إن الـ Method بتقدر توصل لـ Fields الـ Object نفسه من غير ما تاخدهم كـ parameters.

### مثال 1 — Method بسيطة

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

  void printDetails() {
    print('$name | $category | $price EGP | Qty: $quantity');
  }
}
```

لاحظ إن `printDetails()` استخدمت `name` و`price` و`category` و`quantity` مباشرة من غير ما ناخدهم كـ parameters — لأنها "جوه" الـ Object، عارفة بياناته أوتوماتيك.

### مثال 2 — نداء الـ Method من Objects مختلفة

```dart
void main() {
  Product mouse = Product(name: 'Mouse', price: 250, category: 'Electronics', quantity: 40);
  Product tshirt = Product(name: 'T-Shirt', price: 180, category: 'Clothing', quantity: 60);

  mouse.printDetails();
  tshirt.printDetails();
}
```

نفس الـ Method، بس كل Object بيطبع بياناته هو بس.

### أخطاء شائعة (Common Mistakes)

- محاولة نداء Method من غير ما تعمل Object الأول (`Product.printDetails()` غلط — لازم يكون فيه Object زي `mouse.printDetails()`).
- تكرار نفس منطق الطباعة برّه الـ Class بدل ما تستخدم الـ Method.
- الخلط بين Method جوه Class و Function عادية برّه — الفرق إن الـ Method دايمًا مرتبطة بـ Object معين.

### سؤال

إيه الفرق بين Method جوه Class وFunction عادية زي `calculateTotal` اللي كتبناها فوق؟

---

## Slide 21 — Basic Encapsulation

### الأساس (Base Ground)

لحد دلوقتي، أي حد يقدر يغيّر أي Field في الـ Object مباشرة، حتى بقيمة غلط تمامًا (زي `mouse.price = -500;`). ده مشكلة — عايزين نحمي البيانات المهمة من قيم غير منطقية.

**Encapsulation (بشكلها البسيط دلوقتي) = بدل ما تسيب أي حد يغيّر الـ Field مباشرة، تعمل Method مخصصة للتعديل، وهي اللي بتتحقق (Validate) من القيمة قبل ما توافق عليها.**

دلوقتي هنستخدم بس `print()` عشان نبلّغ لو القيمة غلط (مفيش `throw` أو Exceptions لسه — ده موضوع Session 3 بالكامل).

### مثال 1 — من غير حماية (المشكلة)

```dart
void main() {
  Product mouse = Product(name: 'Mouse', price: 250, category: 'Electronics', quantity: 40);
  mouse.price = -500;  // اتقبلت من غير أي اعتراض!
  print(mouse.price);  // -500.0 — سعر سالب منطقيًا مستحيل
}
```

### مثال 2 — مع Method محمية (الحل)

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

  void setPrice(double newPrice) {
    if (newPrice < 0) {
      print('Cannot set a negative price for $name. Price stays $price EGP.');
    } else {
      price = newPrice;
      print('$name price updated to $price EGP');
    }
  }
}

void main() {
  Product mouse = Product(name: 'Mouse', price: 250, category: 'Electronics', quantity: 40);
  mouse.setPrice(-500);  // هيرفض ويطبع تحذير
  mouse.setPrice(300);   // هيقبل ويحدّث السعر
}
```

### أخطاء شائعة (Common Mistakes)

- تغيير الـ Field مباشرة (`mouse.price = -500`) بدل ما تستخدم الـ Method المحمية (`mouse.setPrice(-500)`).
- نسيان الـ `else` في الـ Method، فيحصل تحديث حتى لو القيمة غلط.
- الاعتقاد إن ده "منع نهائي" — في الواقع لسه أي حد يقدر يوصل للـ Field مباشرة لو حب؛ الحماية الكاملة (private fields) موضوع أعمق هنشوفه لاحقًا.

### سؤال

ليه استخدمنا `print()` بس هنا بدل ما نمنع القيمة الغلط بشكل نهائي بـ Exception؟ (تلميح: شوف Session 3 في الـ Roadmap).

### تمرين موجّه (بدون حل)

1. زوّد Method جديدة في `Product` اسمها `setQuantity(int newQuantity)` بتتحقق إن الكمية مش سالبة قبل ما تحدّثها، وتطبع تحذير لو غلط.
2. جرّبها بقيمة سالبة وبقيمة صحيحة واشوف الفرق في الناتج.

---

# القسم الأخير: تجميع كل حاجة

## Slide 22 — Guided Build: بناء Store Brain كامل

دلوقتي هنجمّع كل حاجة اتعلمناها النهاردة في برنامج واحد متكامل — ده الـ **End-of-Session Output** بتاع Session 2.

### الخطوات (هنبنيها مع بعض Live في الـ 45-110 دقيقة)

1. نعرّف `class Product` بالـ Fields الأربعة + Constructor بـ named required parameters (زي Slide 19).
2. نضيف Method `printDetails()` جوه الـ Class (زي Slide 20).
3. نضيف Method `setPrice()` بالـ Encapsulation البسيطة (زي Slide 21).
4. في `main()`، نعمل `List<Product> products` فيها 5-6 منتجات حقيقية.
5. نكتب Function `printAllProducts(List<Product> productList)` بتستخدم `for-in` عشان تطبع كل منتج بـ `.printDetails()`.
6. نكتب Function `calculateTotal(List<Product> productList)` بترجع `double` — إجمالي (سعر × كمية) لكل المنتجات.
7. نكتب Function `searchByName(List<Product> productList, String keyword)` بترجع `List<Product>` فيها بس المنتجات اللي اسمها يحتوي على الـ keyword.
8. نكتب Function `filterByCategory(List<Product> productList, String category)` بترجع `List<Product>` فيها بس منتجات الفئة دي.
9. نعمل `Map<String, String> categoryIcon` بسيطة ونـ loop عليها بـ `.entries` (زي Slide 17).
10. نعمل `List<Product> cart = []` ونضيف لها منتجين بـ `.add()`، ونطبع `calculateTotal(cart)` كـ "إجمالي السلة" الأولي.

### الكود الكامل (مرجع بعد ما نبنيه مع بعض)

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

  void printDetails() {
    print('$name | $category | $price EGP | Qty: $quantity');
  }

  void setPrice(double newPrice) {
    if (newPrice < 0) {
      print('Cannot set a negative price for $name. Price stays $price EGP.');
    } else {
      price = newPrice;
      print('$name price updated to $price EGP');
    }
  }
}

void printAllProducts(List<Product> productList) {
  for (var product in productList) {
    product.printDetails();
  }
}

double calculateTotal(List<Product> productList) {
  double total = 0;
  for (var product in productList) {
    total += product.price * product.quantity;
  }
  return total;
}

List<Product> searchByName(List<Product> productList, String keyword) {
  List<Product> results = [];
  for (var product in productList) {
    if (product.name.toLowerCase().contains(keyword.toLowerCase())) {
      results.add(product);
    }
  }
  return results;
}

List<Product> filterByCategory(List<Product> productList, String category) {
  List<Product> results = [];
  for (var product in productList) {
    if (product.category == category) {
      results.add(product);
    }
  }
  return results;
}

void main() {
  List<Product> products = [
    Product(name: 'Wireless Mouse', price: 250, category: 'Electronics', quantity: 40),
    Product(name: 'Mechanical Keyboard', price: 950, category: 'Electronics', quantity: 15),
    Product(name: 'Cotton T-Shirt', price: 180, category: 'Clothing', quantity: 60),
    Product(name: 'Leather Wallet', price: 320, category: 'Accessories', quantity: 25),
    Product(name: 'Running Shoes', price: 750, category: 'Clothing', quantity: 10),
    Product(name: 'Desk Lamp', price: 220, category: 'Home', quantity: 30),
  ];

  printAllProducts(products);

  double total = calculateTotal(products);
  print('Store total value: $total EGP');

  List<Product> searchResults = searchByName(products, 'shirt');
  printAllProducts(searchResults);

  List<Product> electronics = filterByCategory(products, 'Electronics');
  printAllProducts(electronics);

  Map<String, String> categoryIcon = {
    'Electronics': '🔌',
    'Clothing': '👕',
    'Accessories': '👜',
    'Home': '🏠',
  };
  for (var entry in categoryIcon.entries) {
    print('${entry.key} ${entry.value}');
  }

  List<Product> cart = [];
  cart.add(products[0]);
  cart.add(products[2]);
  print('Cart total: ${calculateTotal(cart)} EGP');
}
```

**ده مش تمرين — ده الكود المرجعي بعد ما نبنيه مع بعض في الـ Guided Build. تمرين الطالب المستقل هيبقى في تمرين الـ 2:05-3:15 (ملف Topic Exercises منفصل).**

---

## Slide 23 — Debugging Practice: لقّط الغلط (بدون حل)

كل الكودات دي فيها غلطة واحدة مقصودة. اقرأ، توقع الغلط، وجرّب تصلحه بنفسك قبل ما تشغّله.

**تنبيه:** بعض الأكواد دي فيها Infinite Loop مقصود — لو شغّلتها قبل ما تصلحها، البرنامج هيفضل شغال من غير ما يوقف. جهّز نفسك توقفه (Ctrl+C في الـ Terminal، أو Stop في DartPad/VS Code) أو الأفضل تصلح الغلط الأول قبل التشغيل.

**Snippet 1 — Infinite Loop**
```dart
int i = 0;
while (i < 5) {
  print('Value: $i');
}
```

**Snippet 2 — Off-by-one**
```dart
List<String> items = ['A', 'B', 'C'];
for (int i = 0; i <= items.length; i++) {
  print(items[i]);
}
```

**Snippet 3 — void استخدمت كأنها بترجع قيمة**
```dart
void calculateTotal(List<double> prices) {
  double total = 0;
  for (var p in prices) {
    total += p;
  }
  return total;
}

void main() {
  double total = calculateTotal([100, 200]);
  print(total);
}
```

**Snippet 4 — Named parameter ناقص**
```dart
void addProduct({required String name, required double price}) {
  print('$name - $price');
}

void main() {
  addProduct(name: 'Mouse');
}
```

**Snippet 5 — List<dynamic> غير مقصودة**
```dart
var cart = ['Mouse', 250, 'Keyboard'];
for (var item in cart) {
  print(item.toUpperCase());
}
```

**Snippet 6 — Map key typo**
```dart
Map<String, double> priceList = {'mouse': 250, 'keyboard': 950};
print(priceList['Mouse']);
```

**Snippet 7 — ترتيب Constructor**

ملحوظة: النسخة دي من `Product` بتستخدم Positional constructor (مش الـ named required constructor اللي بنيناه في Slide 19) — عشان نوضح بالظبط ليه Named Parameters أهم لما يكون فيه أكتر من قيمة من نفس النوع.

```dart
class Product {
  Product(this.name, this.price, this.category, this.quantity);
  String name;
  double price;
  String category;
  int quantity;
}

void main() {
  // المبرمج قصد يبعت الاسم والسعر والفئة والكمية، لكن غلط في الترتيب
  Product p = Product('Electronics', 250, 'Mouse', 40);
  print(p.name);
}
```

لكل Snippet: (1) قول الغلط إيه، (2) قول الناتج المتوقع (Error وقت الكتابة؟ وقت التشغيل؟ ولا ناتج غلط بصمت؟)، (3) صلّحه.

---

## Slide 24 — Cumulative Homework

**الواجب مبني على Store Brain اللي بنيناه النهاردة + بيرجع لـ Session 1:**

1. اعمل `Product` list جديدة فيها **5 منتجات على الأقل** (مختلفة عن أمثلة السيشن).
2. اكتب Function `cartTotalCalculator(List<Product> cart)` بترجع الإجمالي (زي `calculateTotal` بس اسم مختلف — اكتبها من الصفر بنفسك من غير نسخ).
3. اكتب Function بحث بالاسم `searchProduct(List<Product> products, String keyword)` — واستخدم جواها **`if`/`else` أو `switch`** (رجعة لـ Session 1) عشان تطبع رسالة مختلفة لو "مفيش نتائج" ولو "فيه نتيجة واحدة" ولو "فيه أكتر من نتيجة".
4. جهّز 3 Objects بأسعار فيها **قيمة سالبة واحدة على الأقل**، واستخدم `setPrice()` عليهم — تأكد إن الرسالة التحذيرية بتظهر صح.
5. اكتب في تعليق (comment) فوق كل Function: **"دي بتساعد في إيه جوه تطبيق الـ E-commerce بتاعنا؟"**

**بدون حلول — الحل هيتراجع مع بعض في بداية Session 3.**

---

## Slide 25 — Before Next Session Checklist

قبل Session 3 (OOP Part 2 + Null Safety + Exceptions + Async)، اتأكد إنك:

- [ ] كتبت وشغّلت الواجب كامل وشفت الناتج بعينك (مش بس قريته).
- [ ] تقدر تفرّق بسرعة بين `void` function و function بترجع قيمة.
- [ ] تقدر تكتب `class` بسيطة بـ Constructor named parameters من غير ما تفتح السلايدز.
- [ ] فاهم ليه استخدمنا `print()` للتحقق دلوقتي، مش `throw` (هنعرف السبب الكامل Session 3).
- [ ] عندك سؤال أو حاجة مش واضحة؟ اكتبها وهنبدأ بيها في الـ Recap الجاي.

---

## Slide 26 — Summary

النهاردة اتعلمنا:

- **Loops**: `for`, `while`, `do-while`, `for-in`, `break`, `continue` — كلها طرق نمنع بيها تكرار الكود.
- **Functions**: `void` مقابل `return`, positional مقابل named parameters, `required`.
- **Collections**: `List` (ترتيب + index) و`Map` (Key → Value، وصول مباشر).
- **OOP Part 1**: `class` و `object`، Fields، Constructor بـ named parameters، Methods، ومبدأ بسيط لـ Encapsulation بالـ `print()` validation.

بنيت أول نسخة من **Store Brain** — البرنامج ده هو نفسه هيتحول تدريجيًا لتطبيق Flutter كامل بداية من Session 4.

**Session الجاية:** هناخد الـ `Product` class ده خطوة قدام — Inheritance, Null Safety, Exceptions, و Async عشان نحاكي تحميل المنتجات وعمل Order زي ما هيحصل فعليًا مع API حقيقي بعدين.

---

## Slide 27 — Vocabulary Quick Reference | مرجع سريع للمصطلحات

| Term | المعنى المبسط | رابط رسمي |
|---|---|---|
| **for loop** | تكرار كود عدد مرات معروف بشرط وخطوة محددين | https://dart.dev/language/loops |
| **while / do-while** | تكرار كود لحد ما شرط يبقى غلط | https://dart.dev/language/loops |
| **for-in** | تكرار على عناصر Collection من غير index | https://dart.dev/language/loops |
| **break** | يوقف الـ Loop بالكامل فورًا | https://dart.dev/language/loops |
| **continue** | يتخطى العنصر الحالي ويكمل للي بعده | https://dart.dev/language/loops |
| **Function** | كتلة كود بإسم تقدر تناديها بدل ما تكررها | https://dart.dev/language/functions |
| **void** | Function من غير قيمة ترجعها | https://dart.dev/language/functions |
| **return** | يرجّع قيمة من الـ Function ويقفلها | https://dart.dev/language/functions |
| **Parameter** | الاسم المعرّف جوه تعريف الـ Function | https://dart.dev/language/functions |
| **Argument** | القيمة الحقيقية المبعوتة عند النداء | https://dart.dev/language/functions |
| **Positional parameter** | الترتيب هو اللي بيحدد القيمة لمين | https://dart.dev/language/functions#positional-parameters |
| **Named parameter** | تحديد القيمة بالاسم بدل الترتيب | https://dart.dev/language/functions#named-parameters |
| **required** | يخلي named parameter إجباري | https://dart.dev/language/functions#named-parameters |
| **List** | قائمة مرتبة من القيم بـ index | https://dart.dev/language/collections#lists |
| **Map** | مجموعة أزواج Key → Value | https://dart.dev/language/collections#maps |
| `List<dynamic>` | List بدون نوع محدد — خطر لأنها بتقبل أي نوع | https://dart.dev/language/collections |
| **class** | القالب أو التصميم العام لبيانات وسلوك متكرر | https://dart.dev/language/classes |
| **object** | نسخة حقيقية اتعملت من Class | https://dart.dev/language/classes |
| **field / property** | متغير جوه الـ Class بيمثّل بيانات الـ Object | https://dart.dev/language/classes#instance-variables |
| **constructor** | Function خاصة بتتنفذ تلقائيًا عند إنشاء Object جديد | https://dart.dev/language/constructors |
| **method** | Function جوه Class مرتبطة بـ Object معين | https://dart.dev/language/classes#methods |
| **encapsulation** | حماية البيانات من قيم غير منطقية عبر Methods مخصصة | https://dart.dev/language/classes |

---

## Slide 28 — References / Resources

- Dart Language Tour — Loops: https://dart.dev/language/loops
- Dart Language Tour — Functions: https://dart.dev/language/functions
- Dart Language Tour — Collections: https://dart.dev/language/collections
- Dart Language Tour — Classes: https://dart.dev/language/classes
- Dart Language Tour — Constructors: https://dart.dev/language/constructors
- Flutter for Beginners PDF (مرجع ثانوي/قديم) — استخدمناه كمرجع تاريخي بس؛ الـ syntax والأمثلة في الملف ده محدّثة على أحدث Dart style، متتبعش الأمثلة القديمة في الـ PDF لو اختلفت مع اللي هنا.

**ملحوظة:** لو أي مفهوم هنا اتغيّر أو اتحدّث في نسخة أحدث من Dart، ارجع دايمًا للرابط الرسمي فوق قبل ما تعتمد على أي كتاب أو مصدر قديم.
