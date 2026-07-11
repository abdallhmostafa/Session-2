# Session 2 — Instructor Complete Guide
## Loops + Functions + Parameters + Clean Naming

---

## 1. Session Identity

| Item | Value |
|---|---|
| Session Number | 2 |
| Session Title | Loops + Functions + Parameters + Clean Naming |
| Level | Beginner — Phase 1 (Dart for Flutter) |
| Duration | 4 hours |
| Final Student Output | Receipt Calculator console program (loops + functions + parameters) |
| Coding Environment | DartPad (أساسي) **+ مسار موازي كامل** بـ dart:io / VS Code (الـ setup اتعمل في Session 1) |
| Coverage Depth | Full deep coverage (auto-expanded) |
| Student Assumption | خلصوا Session 1 (variables, types, final/const, string methods/conversion, if/switch) |

---

## 2. Required Previous Knowledge

- Session 1 كامل: variables, types (String/int/double/bool), final/const, string methods (trim/toUpperCase/contains), type conversion (parse/toString), if/else/switch.
- من غير الأساس ده، الطالب مش هيقدر يفهم `for (int i = 1; i <= 5; i++)` لأنها بتستخدم نفس الـ comparison operators.

---

## 3. What Students Probably Know / Do Not Know

**المفروض يعرفوه من Session 1:**
- يفرقوا بين `=` و `==`.
- يكتبوا شرط if/else بسيط.
- يحوّلوا String لرقم بـ `int.parse()`.

**افترض إنهم لسه ماعرفوش:**
- أي شكل تكرار (loop) خالص.
- فكرة إن الكود ممكن "يتلف على نفسه".
- الفرق بين function وmethod (هيتقال بسيط بس مش هنعمّق).
- الفرق بين parameter و argument.
- أي حاجة عن named/optional parameters.

---

## 4. Session Vocabulary Map

| Term (English) | شرح عربي مصري | القرار |
|---|---|---|
| loop | تكرار مجموعة خطوات لحد ما شرط معين يتحقق | نشرح دلوقتي |
| for loop | تكرار بعدد مرات معروف مسبقًا | نشرح دلوقتي |
| while loop | تكرار طول ما شرط صح، من غير ما تعرف عدد المرات مقدمًا | نشرح دلوقتي |
| do-while loop | زي while بس بينفذ مرة الأول قبل ما يتأكد من الشرط | نشرح دلوقتي |
| for-in loop | تكرار على عناصر مجموعة (list) عنصر عنصر | نلمسه بس (هيتعمق في Session 3 مع Collections) |
| loop counter | المتغير اللي بيعد كل لفة (زي i) | نشرح دلوقتي |
| break | يوقف الحلقة كلها فورًا | نشرح دلوقتي |
| continue | يتخطى باقي اللفة الحالية وينط للي بعدها | نشرح دلوقتي |
| infinite loop | حلقة من غير شرط يوقفها — بتعلّق البرنامج | نشرح كتحذير |
| off-by-one bug | خطأ شائع في حدود الحلقة (`<` بدل `<=` أو العكس) | نشرح دلوقتي |
| function | كتلة كود ليها اسم تقدر تستدعيها أكتر من مرة | نشرح دلوقتي |
| function signature | اسم الدالة + النوع اللي بترجعه + الـ parameters بتاعتها | نشرح دلوقتي |
| function body | الكود جوه الأقواس بتاعت الدالة | نشرح دلوقتي |
| void | الدالة مش هترجع أي قيمة | نشرح دلوقتي |
| return | الدالة بترجع قيمة لمكان الاستدعاء | نشرح دلوقتي |
| return type | نوع القيمة اللي الدالة بترجعها | نشرح دلوقتي |
| parameter | "الكرسي الفاضي" في تعريف الدالة | نشرح دلوقتي |
| argument | القيمة الحقيقية اللي بتحطها في الكرسي وقت الاستدعاء | نشرح دلوقتي |
| positional parameter | parameter بياخد قيمته حسب ترتيبه | نشرح دلوقتي |
| optional positional parameter (`[ ]`) | parameter اختياري بيتحدد بالترتيب | نلمسه بس |
| named parameter (`{ }`) | parameter بتحدده بالاسم وقت الاستدعاء | نشرح دلوقتي |
| required | يجبر إنك تديله قيمة وقت الاستدعاء | نشرح دلوقتي |
| default value | قيمة تلقائية للـ parameter لو محددتهاش | نشرح دلوقتي |
| arrow function (`=>`) | صيغة مختصرة لدالة بترجع تعبير واحد بس | نشرح دلوقتي |
| function naming | تسمية الدالة بفعل يوضح شغلها | نشرح دلوقتي |
| function responsibility | مبدأ إن الدالة تعمل حاجة واحدة بس | نلمسه بس |
| clean naming (camelCase/PascalCase) | قواعد تسمية المتغيرات والدوال والكلاسات | نشرح دلوقتي |
| dart:io | مكتبة Dart للتعامل مع المدخلات/المخرجات محليًا | نشرح كمسار موازي (VS Code) |
| stdin.readLineSync() | دالة بتقرأ سطر من المستخدم في التيرمنال | نشرح كمسار موازي (VS Code) |

---

## 5. References Used

- Dart official docs — Loops: https://dart.dev/language/loops
- Dart official docs — Functions: https://dart.dev/language/functions
- ملف المشروع: `Full_Detailed_Beginner_18_Session_Delivery_Plan_Refactored_Mental_Model_v3_Review_Fixes.md` (Session 2 section)
- ملف المشروع: `flutter_instructor_learning_lab_resources.md`

**ملاحظة عن التحديث:** الـ syntax المستخدمة (named parameters + `required` + arrow functions) متوافقة مع Dart الحديث. مفيش حاجة قديمة تتصحح هنا.

---

## 6. Why This Topic Exists (قبل أي تعريف)

**المشكلة:** لو عندك 5 طلبات في مطعم، هتكتب `print()` 5 مرات يدوي؟ لو بقوا 500 طلب؟ الكود هيبقى مستحيل تتحكم فيه أو تعدّله. الحل: **loops** بتكرر خطوة واحدة على قد ما نحتاج، و **functions** بتدّي اسم لمجموعة خطوات عشان تستخدمها في أي مكان من غير ما تنسخها.

---

## 7. The Real Problem Before The Solution

اسأل الطلاب: "لو عندك 5 منتجات في الفاتورة، هتكتب سطر print منفصل لكل واحد؟ إيه اللي هيحصل لو بقوا 50 منتج؟"

---

## 8. Pain of Not Having This

- **من غير loops:** أي تكرار = نسخ ولصق يدوي، وأي تعديل بسيط يعني تعديل كل نسخة.
- **من غير functions:** نفس منطق الحساب (زي حساب الإجمالي) هيتكرر في كل مكان محتاجه، وأي تعديل في المنطق يعني تعديل كل نسخة منه على حدة.

---

## 9. Mental Model & Visual Explanation

**Loop analogy:** الحلقة زي سير متحرك (conveyor belt) بينقل نفس الخطوة على كل عنصر واحد ورا التاني.

**Function analogy:** الدالة زي ماكينة صغيرة: بتدخلها مدخلات (parameters)، هي بتعالجها، وبتطلعلك ناتج (return) أو تنفذ فعل مباشر (void).

**Visual idea:** ارسم سير متحرك بيغذّي ماكينة — بالظبط زي الـ simulation المرفقة (`session2_simulation/index.html`) اللي بتوضح الحلقة بتاخد عنصر عنصر وتديه للدالة.

---

## 10. Topic-by-Topic Complete Explanation

### 10.1 Why Repeated Manual Code Is Bad
وضّح بمثال: طباعة "Processing order 1" لحد 5 يدويًا = 5 أسطر متطابقة تقريبًا. أي تغيير في الرسالة يعني تعديل كل الأسطر.

### 10.2 for loop
```dart
for (int orderNumber = 1; orderNumber <= 5; orderNumber++) {
  print('Processing order $orderNumber');
}
```
- الجزء الأول (`int orderNumber = 1`) بينفذ مرة واحدة بس (التهيئة).
- الجزء التاني (`orderNumber <= 5`) بيتفحص قبل كل لفة.
- الجزء التالت (`orderNumber++`) بينفذ بعد كل لفة.

### 10.3 while loop
```dart
int count = 1;
while (count <= 5) {
  print('Count: $count');
  count++;
}
```
اشرح إن `while` بيتأكد من الشرط الأول، ولو غلط من البداية، الكود جواه مش هينفذ خالص.

### 10.4 do-while loop
```dart
int count = 1;
do {
  print('Count: $count');
  count++;
} while (count <= 5);
```
اشرح الفرق الجوهري: `do-while` بينفذ مرة واحدة على الأقل حتى لو الشرط غلط من الأول.

### 10.5 for-in loop (لمسة بسيطة، هيتعمق في Session 3)
```dart
List<String> items = ['Burger', 'Fries', 'Cola'];
for (var item in items) {
  print(item);
}
```

### 10.6 break و continue
```dart
for (int orderNumber = 1; orderNumber <= 5; orderNumber++) {
  if (orderNumber == 3) {
    continue; // يتخطى الطلب رقم 3
  }
  if (orderNumber == 5) {
    break; // يوقف الحلقة كلها
  }
  print('Processing order $orderNumber');
}
```

### 10.7 Loop Counter & Common Bugs
- **Infinite loop:** نسيان `orderNumber++` يخلي الشرط يفضل صح للأبد.
- **Off-by-one:** استخدام `<` بدل `<=` بيخلي آخر عنصر يتفوّت.

### 10.8 Function Overview + void vs return
```dart
void printOrderLine(String name, int quantity, double price) {
  print('$name x$quantity = ${quantity * price}');
}

double calculateTotal(double price, int quantity) {
  return price * quantity;
}
```
- `void`: الدالة بتنفذ فعل (زي print) ومترجعش قيمة تتخزن.
- `return`: الدالة بترجع قيمة تقدر تخزنها في متغير.

### 10.9 Parameters vs Arguments
```dart
void greet(String name) { // name = parameter
  print('Hello $name');
}
greet('Ali'); // 'Ali' = argument
```

### 10.10 Positional Parameters
```dart
void printOrderLine(String name, int quantity, double price) { ... }
printOrderLine('Burger', 2, 80); // الترتيب لازم يتطابق
```

### 10.11 Optional Positional Parameters
```dart
void greet(String name, [String? title]) {
  print(title != null ? '$title $name' : name);
}
```
نلمسها بس — الشكل الأساسي المستخدم في السيشن هو named parameters.

### 10.12 Named Parameters + required + Default Values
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
- `required` يجبرك تدي قيمة.
- `discount = 0` قيمة افتراضية لو محددتهاش.

### 10.13 Arrow Functions
```dart
int square(int x) => x * x;
```
اشرح إنها بس اختصار لدالة بترجع تعبير واحد.

### 10.14 Clean Naming
- camelCase للمتغيرات والدوال: `calculateTotal`, `studentName`.
- PascalCase للكلاسات (هييجي Session 3): `Product`.
- اسم الدالة لازم يكون فعل يوضح شغلها: `printOrderLine` مش `doStuff`.

### 10.15 dart:io — المسار المحلي الموازي (VS Code)
```dart
import 'dart:io';

void main() {
  stdout.write('Enter quantity: ');
  String? input = stdin.readLineSync();
  int quantity = int.parse(input ?? '0');
  print('You entered: $quantity');
}
```
**ملاحظة مهمة:** `stdin.readLineSync()` بترجع `String?` (ممكن تكون null)، فلازم fallback زي `?? '0'` قبل الـ parse. ده أول تلامس بسيط جدًا مع فكرة الـ nullable من غير ما نفتح باب null safety الكامل (هييجي Session 4).

---

## 11. Guided Build — DartPad path + Local (dart:io) path جنب بعض

| الخطوة | DartPad | Local (VS Code + dart:io) |
|---|---|---|
| 1. طباعة أرقام الطلبات | استخدم `for` بقيمة `quantity` ثابتة (hardcoded) | نفس الكود، لكن اقرأ `quantity` بـ `stdin.readLineSync()` |
| 2. دالة printOrderLine | نفس الكود بالظبط | نفس الكود بالظبط |
| 3. دالة calculateTotal | استدعيها بقيم ثابتة | استدعيها بقيم مقروءة من المستخدم عبر dart:io |
| 4. تجربة break/continue | جرّب بالتغيير اليدوي لقيمة orderNumber | جرّب بإدخال رقم الطلب اللي عايز توقف عنده من الـ console |

**Instructor Note:** وضّح للطلاب إن DartPad هو الافتراضي، والمسار المحلي ده اختياري بس متاح بالكامل لمين عايز يتمرن أكتر على بيئة حقيقية.

---

## 12. Bad vs Better Code

**Bad:**
```dart
void main() {
  print('Processing order 1');
  print('Processing order 2');
  print('Processing order 3');
  print('Processing order 4');
  print('Processing order 5');
}
```
**Problem:** تكرار يدوي، أي تعديل في الرسالة يعني تعديل 5 أسطر.

**Better:**
```dart
void main() {
  for (int orderNumber = 1; orderNumber <= 5; orderNumber++) {
    print('Processing order $orderNumber');
  }
}
```

---

## 13. Debugging Scenarios

### Scenario A — Infinite Loop
- **Bug:** نسيان `orderNumber++`.
- **Cause:** الشرط فاضل صح للأبد.
- **How to debug:** لو DartPad علّق أو الكونسول بيطبع بلا توقف، دي علامة infinite loop.
- **Fix:** تأكد إن المتغير بيتغير جوه الحلقة.
- **Prevention:** بعد ما تكتب أي `while`، اسأل "إيه اللي هيخلي الشرط ده يبقى غلط يومًا ما؟"

### Scenario B — Named Parameter Called Positionally
- **Bug:** `calculateTotal(80, 2)` بدل `calculateTotal(price: 80, quantity: 2)`.
- **Cause:** نسيان صيغة الاستدعاء لما تكون named.
- **Fix:** استخدم `price:` و `quantity:` صراحة.
- **Prevention:** لما تعرّف دالة بـ named parameters، اكتب تحتها مباشرة سطر استدعاء صحيح كمثال.

---

## 14. Common Student Mistakes

- استخدام `<` بدل `<=` (أو العكس) والوقوع في off-by-one.
- الخلط بين `void` و دالة بترجع قيمة.
- استخدام forEach قبل ما يفهموا الدوال أساسًا.
- الانتقال لـ named parameters من غير أساس positional.
- نسيان الـ fallback بعد `stdin.readLineSync()`.

---

## 15. Teaching Script

> "لو أنا عايز أطبع نفس الجملة 100 مرة بأرقام مختلفة، مش معقول أكتبها 100 سطر. الحلقة بتقولّي: كرر الخطوة دي، وغيّر رقم واحد بس في كل مرة. والدالة بتقولّي: الخطوات دي كلها عندها اسم، تقدر تناديها في أي حتة."

---

## 16. Instructor-Only Deep Notes

- الفرق بين `for` و `for-in`: الأول بيتحكم في counter يدوي، التاني بيتلف على عناصر collection مباشرة — هنعمّق فيه مع الـ Lists في Session 3.
- Arrow functions (`=>`) هي syntactic sugar فقط — أي حاجة تتكتب بيها تقدر تتكتب بجسم `{ }` عادي.
- `required` مع named parameters هو إجبار compile-time، مش runtime check — يعني الخطأ هيظهر وانت بتكتب الكود مش وقت التشغيل.

---

## 17. What to Simplify for Beginner
- متتكلمش عن higher-order functions أو closures خالص.
- متستخدمش forEach قبل ما تتأكد إنهم فاهمين الدوال كويس.

## 18. What Belongs to Intermediate
- typedef، functions as objects، callbacks (هتيجي مع الـ API/state management لاحقًا).

## 19. What Belongs to Advanced/Instructor-only
- تفاصيل الأداء الداخلي للحلقات في Dart VM.

## 20. What to Postpone and Why

| Concept | ليه بيتأجل |
|---|---|
| Collections (List/Set/Map) | Session 3 — محتاجين أساس الدوال والحلقات الأول |
| Classes/Objects | Session 3 |
| Closures/Callbacks | بعد ما يتمكنوا من الدوال الأساسية |

---

## 21. In-Session Tasks
1. **Guided build:** بناء Receipt Calculator خطوة خطوة (DartPad + مسار Local جنب بعض).
2. **Pair task:** كل زوج يبني نسخة بمنتجات مختلفة.

## 22. Homework
- بناء `calculateGradeStatus(score)` بترجع Passed/Failed/Excellent.
- بناء `printStudentReport(name, score)` بتنادي الدالة اللي فوق.
- معالجة List من 5 درجات ثابتة بـ loop.
- تحدي اختياري محلي: اقرأ درجة واحدة من الـ console باستخدام dart:io.

## 23. Quiz / Check Questions
1. ليه `return` مفيد حتى لو `print` بيوريك النتيجة؟
2. إيه الفرق بين parameter و argument بجملة واحدة؟
3. إيه اللي بيحصل لو نسيت `orderNumber++` جوه for loop؟

## 24. Debugging Task
اديهم كود فيه `calculateTotal(80, 2)` بدل الاستدعاء الصحيح بالـ named parameters، واطلب يصلحوه.

## 25. Refactor Task
اديهم كود فيه 5 أسطر print متكررة، واطلب يحولوها لـ for loop + function.

## 26. Git/GitHub Deliverable
Git اختياري خفيف هنا (مفيش branches لسه) — لو الطلاب جاهزين، commit للـ Session 1 و Session 2 مع بعض.

## 27. Evaluation Checklist
- [ ] استخدم for loop بشكل صحيح بدون off-by-one.
- [ ] بنى دالة واحدة على الأقل بـ void وواحدة بـ return.
- [ ] استخدم named parameters مع required بشكل صحيح.
- [ ] الأسماء واضحة (camelCase، أفعال للدوال).
- [ ] لو استخدم dart:io، عمل fallback بعد readLineSync().

## 28. Visualization / Simulation
استخدم المرفق `session2_simulation/index.html` (+ style.css + script.js) — فيه 3 أوضاع:
- **Loop فقط:** يوضح for loop مع continue على الطلب رقم 3.
- **Function فقط:** يوضح الفرق بين دالة void ودالة return، مع إمكانية تغيير القيم.
- **Combined:** يوضح إزاي الحلقة بتنده على الدالة في كل لفة لبناء فاتورة كاملة (نفس فكرة الـ Receipt Calculator).

افتح `index.html` في أي متصفح وشغّله live قدام الطلاب، اضغط "Step" سطر سطر ووازيها بالكود على الشاشة.

---

## 29. Final Session Flow Reminder (4 Hours)

| Time | Activity |
|---|---|
| 0:00–0:15 | Entry Check (8-10 أسئلة سريعة على Session 1) |
| 0:15–0:45 | Problem + mental model + visual (استخدم الـ simulation هنا) |
| 0:45–1:50 | Guided live coding (DartPad + مسار Local جنب بعض) |
| 1:50–2:05 | Break |
| 2:05–3:15 | Student exercise / pair task |
| 3:15–3:45 | Debugging + refactor |
| 3:45–4:00 | Check question + homework |
