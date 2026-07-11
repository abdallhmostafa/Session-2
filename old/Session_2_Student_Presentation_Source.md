# Session 2 — Student Presentation Source
## Loops + Functions + Parameters + Clean Naming

---

## Deck Metadata

- **Session Number:** 2
- **Session Title:** Loops + Functions + Parameters + Clean Naming
- **Track/Level:** Flutter Diploma — Beginner
- **Duration:** 4 hours
- **Final Student Output:** Receipt Calculator console program
- **Presentation Language:** عربي مصري + مصطلحات إنجليزي
- **Suggested Visual Style:** نفس هوية Session 1 — ألوان هادية، خط واضح، كود بخط monospace. ينفع تستخدم الـ simulation المرفقة (`session2_simulation/`) كعرض حي بدل سلايد ثابتة في جزء الـ mental model.

---

### Slide 1 — Cover
- **Kicker:** Flutter Diploma — Session 2
- **Title:** Loops + Functions + Parameters
- **Content:** اسم السيشن + شعار "كرر بذكاء، مش بالنسخ واللصق".

---

### Slide 2 — Entry Check (Quick Test)
- **Kicker:** قبل ما نبدأ — اختبار سريع (Session 1)
- **Purpose:** اختبار سريع 15 دقيقة على محتوى Session 1، مش شرح جديد.
- **Content (8 أسئلة سريعة):**
  1. إيه الفرق بين `=` و `==`؟
  2. اكتب مثال على `final` ومثال على `const`.
  3. حوّل `'25'` لرقم — إيه الأمر المستخدم؟
  4. إيه ناتج `'  Ali  '.trim()`؟
  5. اكتب شرط if/else بسيط لتحديد لو رقم موجب أو سالب.
  6. ليه switch محتاج `default`؟
  7. إيه نوع القيمة اللي بيرجعها `int.parse('10')`؟
  8. صحّح الخطأ: `if (grade = 50)`.
- **Speaker note:** صحّح شفهيًا بسرعة، ركّز بس على أي فجوة تؤثر على فهم الـ loop condition النهارده.

---

### Slide 3 — How I Am
- **Kicker:** خليني أفكّرك بنفسي
- **Content:**
  - Flutter Developer with more than 3+ years of experience building and optimizing production mobile apps across enterprise, HR, medical, and B2B domains.
  - **تابعني:**
    - Telegram: https://t.me/abdallh_mostafa
    - LinkedIn: https://www.linkedin.com/in/abdallh-mostafa-elrabiey/
    - Portfolio: https://abdallh-mostafa-portfolio.web.app/
    - Instagram: https://www.instagram.com/abdallh_elrabiey/
- **Speaker note:** سلايد قصيرة، مجرد تذكير — متاخدش وقت كبير زي أول سيشن.

---

### Slide 4 — Course Roadmap
- **Kicker:** فاكرين إحنا فين
- **Content:**
  - Phase 1 (Session 1-4): أساسيات Dart — إحنا دلوقتي في Session 2.
  - Phase 2 (Session 5-11): Flutter UI + Git.
  - Phase 3 (Session 12-18): بيانات حقيقية + مشروع التخرج.

---

### Slide 5 — Session Format
- **Kicker:** إيقاع الـ 4 ساعات النهارده
- **Content:**
  - 0:00–0:15 → Entry Check سريع
  - 0:15–0:45 → المشكلة + mental model
  - 0:45–1:50 → Guided Coding
  - 1:50–2:05 → Break
  - 2:05–3:15 → تمرين
  - 3:15–3:45 → Debugging + Refactor
  - 3:45–4:00 → سؤال فهم + الواجب

---

### Slide 6 — What You Learn Today
- **Content:**
  - التكرار (Loops): for / while / do-while
  - break و continue
  - الدوال (Functions): void vs return
  - Parameters: positional / named / required
  - Clean Naming

---

### Slide 7 — Why This Matters
- **Problem:** لو عندك 50 طلب في فاتورة، هتكتب 50 سطر print يدوي؟
- **Question:** إيه اللي هيحصل لو غيرت شكل الرسالة وعندك 50 نسخة منها؟

---

### Slide 8 — Problem Before Solution: Loops
- **Content:** طباعة "Processing order 1" لحد 5 يدويًا = تكرار ممل وخطر (أي تعديل يعني تعديل كل الأسطر).
- **Visual idea:** سير متحرك (conveyor belt) بينقل نفس الخطوة على عناصر مختلفة — زي الـ simulation.

---

### Slide 9 — Concept: for loop
- **Problem:** عايز تكرر خطوة عدد مرات معروف.
- **Simple definition:** for بتتكون من 3 أجزاء: بداية، شرط، تحديث.
- **Code:**
```dart
for (int orderNumber = 1; orderNumber <= 5; orderNumber++) {
  print('Processing order $orderNumber');
}
```
- **Visual analogy:** زي عداد بيعد من 1 لـ 5 وبيطبع في كل خطوة.
- **Try:** غيّر `<= 5` لـ `<= 3` وشوف الفرق.
- **Question:** لو نسينا `orderNumber++`، هيحصل إيه؟

---

### Slide 10 — Concept: while loop
- **Problem:** مش عارف عدد المرات بالظبط مقدمًا.
- **Code:**
```dart
int count = 1;
while (count <= 5) {
  print('Count: $count');
  count++;
}
```
- **Common mistake:** نسيان `count++` → infinite loop.
- **Question:** إيه اللي بيحصل لو الشرط غلط من الأول؟

---

### Slide 11 — Concept: do-while loop
- **Simple definition:** بينفذ مرة واحدة على الأقل حتى لو الشرط غلط.
- **Code:**
```dart
int count = 1;
do {
  print('Count: $count');
  count++;
} while (count <= 5);
```
- **Question:** إيه الفرق الجوهري بينه وبين while؟

---

### Slide 12 — Concept: break & continue
- **Code:**
```dart
for (int orderNumber = 1; orderNumber <= 5; orderNumber++) {
  if (orderNumber == 3) {
    continue; // يتخطى رقم 3
  }
  if (orderNumber == 5) {
    break; // يوقف كل حاجة
  }
  print('Processing order $orderNumber');
}
```
- **Mini task:** توقع الناتج قبل ما تشغّل.
- **Interaction:** شغّل الـ Loop simulation دلوقتي وشوف continue شغالة إزاي لايف.

---

### Slide 13 — Common Loop Mistakes
- **Content:**
  - نسيان تحديث الـ counter → infinite loop
  - استخدام `<` بدل `<=` → off-by-one
- **Speaker note:** جرّب واحدة منهم لايف وسيب الطلاب يلاحظوا المشكلة بنفسهم.

---

### Slide 14 — Why Functions?
- **Problem:** لو نفس منطق الحساب مكرر في أكتر من مكان، أي تعديل يعني تعديل كل نسخة.
- **Simple definition:** Function = كتلة كود ليها اسم، تقدر تستدعيها أكتر من مرة.
- **Visual analogy:** الدالة زي ماكينة: مدخلات → معالجة → ناتج.

---

### Slide 15 — What is a Function? / Function Structure
- **Code:**
```dart
void printOrderLine(String name, int quantity, double price) {
  print('$name x$quantity = ${quantity * price}');
}
```
- **Explain symbols:** `void` = مترجعش قيمة، `printOrderLine` = الاسم، القوسين = الـ parameters، الجسم جوه `{ }`.

---

### Slide 16 — Calling a Function
- **Code:**
```dart
printOrderLine('Burger', 2, 80);
```
- **Question:** إيه الفرق بين تعريف الدالة واستدعاءها؟

---

### Slide 17 — void vs return
- **Code:**
```dart
void printOrderLine(...) { print(...); } // مفيش return

double calculateTotal(double price, int quantity) {
  return price * quantity; // بيرجع قيمة
}
```
- **Question:** ليه return مفيد حتى لو print بيوريك النتيجة على الشاشة؟
- **Interaction:** افتح Function simulation وبدّل بين الوضعين، شوف الفرق في الـ output slot.

---

### Slide 18 — Parameters vs Arguments
- **Simple definition:** Parameter = الكرسي الفاضي في تعريف الدالة. Argument = القيمة الحقيقية وقت النداء.
- **Code:**
```dart
void greet(String name) { // name = parameter
  print('Hello $name');
}
greet('Ali'); // 'Ali' = argument
```

---

### Slide 19 — Positional Parameters
- **Code:**
```dart
void printOrderLine(String name, int quantity, double price) { ... }
printOrderLine('Burger', 2, 80); // الترتيب مهم جدًا
```
- **Common mistake:** تبديل ترتيب القيم بالغلط.

---

### Slide 20 — Named Parameters & required & Default Values
- **Code:**
```dart
double calculateTotal({
  required double price,
  required int quantity,
  double discount = 0,
}) {
  double total = price * quantity;
  return total - discount;
}

calculateTotal(price: 80, quantity: 2, discount: 10);
```
- **Common mistake:** نداء الدالة زي positional (`calculateTotal(80, 2)`) وهي معرّفة named.
- **Question:** إيه الفايدة من كتابة اسم الـ parameter وقت النداء؟

---

### Slide 21 — Arrow Functions
- **Code:**
```dart
int square(int x) => x * x;
```
- **Simple definition:** اختصار لدالة بترجع تعبير واحد بس.

---

### Slide 22 — Clean Naming
- **Content:**
  - camelCase للمتغيرات والدوال: `calculateTotal`
  - اسم الدالة لازم يكون فعل واضح: `printOrderLine` مش `doStuff`
- **Question:** ليه اسم زي `x1` مش اسم كويس لمتغير؟

---

### Slide 23 — Common Function Errors
- **Content:**
  - نداء named parameter كأنه positional
  - نسيان return في دالة مفروض ترجع قيمة
  - دالة بتعمل أكتر من مسؤولية واحدة

---

### Slide 24 — Debugging / Fix Slide
- **Bug:** `calculateTotal(80, 2)` بدل الاستدعاء الصحيح.
- **Fix:** `calculateTotal(price: 80, quantity: 2)`.
- **Prevention:** لما تعرّف دالة named، اكتب تحتها مباشرة استدعاء صحيح كمثال.

---

### Slide 25 — Optional Local Path: dart:io (VS Code)
- **Kicker:** لو شغّال محليًا مش على DartPad
- **Code:**
```dart
import 'dart:io';

void main() {
  stdout.write('Enter quantity: ');
  String? input = stdin.readLineSync();
  int quantity = int.parse(input ?? '0');
  print('You entered: $quantity');
}
```
- **Common mistake:** نسيان الـ `?? '0'` بعد `readLineSync()` — القيمة ممكن تكون null.
- **Speaker note:** ده مسار اختياري بس متاح بالكامل، مش بديل لـ DartPad.

---

### Slide 26 — Practice Task: Receipt Calculator
- **Content:**
  - دالة `printOrderLine(name, quantity, price)`
  - دالة `calculateTotal({required price, required quantity, discount = 0})`
  - حلقة تطبع أرقام الطلبات من 1 لـ 5، تتخطى رقم 3، وتوقف عند 5
- **Mini task:** ابني البرنامج كامل بنفسك.
- **Interaction:** افتح Combined simulation وقارن ناتجك بيها.

---

### Slide 27 — Full Program (Final Mini-Feature)
```dart
void printOrderLine(String name, int quantity, double price) {
  print('$name x$quantity = ${quantity * price}');
}

double calculateTotal({
  required double price,
  required int quantity,
  double discount = 0,
}) {
  double total = price * quantity;
  return total - discount;
}

void main() {
  printOrderLine('Burger', 2, 80);
  printOrderLine('Fries', 1, 30);

  double total = calculateTotal(price: 80, quantity: 2, discount: 10);
  print('Total after discount: $total');

  for (int orderNumber = 1; orderNumber <= 5; orderNumber++) {
    if (orderNumber == 3) {
      continue;
    }
    print('Processing order $orderNumber');
  }
}
```

---

### Slide 28 — Homework
- **Content:**
  - `calculateGradeStatus(score)` → ترجع Passed/Failed/Excellent
  - `printStudentReport(name, score)` بتنادي الدالة اللي فوق
  - معالجة List من 5 درجات ثابتة بـ loop
  - تحدي اختياري محلي: اقرأ درجة من الـ console بـ dart:io

---

### Slide 29 — Coming Later / هنشرحها بعدين
- **Content:**
  - Collections: List, Set, Map (Session 3)
  - Classes/Objects (Session 3)
  - Closures/Callbacks (لاحقًا)

---

### Slide 30 — Before Next Session Checklist
- **Content:**
  - [ ] بنيت الـ Receipt Calculator وشغّلته
  - [ ] عملت الـ Homework
  - [ ] فاهم الفرق بين parameter و argument
  - [ ] فاهم الفرق بين void و return

---

### Slide 31 — Summary
- **Content:**
  - for/while/do-while بتكرر خطوات
  - break/continue بيتحكموا في مسار الحلقة
  - الدوال بتدّي اسم لمجموعة خطوات
  - named parameters + required بتوضح الاستدعاء
- **Speaker note:** اختم بسؤال شفهي سريع قبل ما تسيبهم يروحوا.
