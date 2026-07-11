/*

  // i++ = post increment, use the current value first then increase it
  // ++i = pre increment, increase i first then use the new value

============ Loops ============
loop : used to repeat a particular set of commands until certain conditions are not completed


============ Function ============ 
=> The function take inputs, do some specific computation and produces output.
=.  two types of parameters: optional and required.
=> Functions make it easy to divide the complex program into smaller sub-groups and increase the code reusability of the program.
=> Arrow Function or Lambda functio

============ Collection ============
Collections are groups of objects that represent a particular element
Map, list, LinkedList, Queue, Set

============ OOP ============
interface describes what an object must be able to do

*/

/// Comments
/// arrow Function
///                     // Params

void main() {
  List<int> names = [1, 2, 3,4];

  for (var i = 0; i < names.length; i++) {
    print(names[i] + 10);
  }
}
