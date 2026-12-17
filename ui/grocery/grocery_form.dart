import 'package:flutter/material.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key, required this.onCreated});
  final void Function(Grocery) onCreated;

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itenName = "";

  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  String quantityInput = "";
  int? get quantity => int.tryParse(quantityInput);
  bool get showQuantityMessage => quantityInput.isNotEmpty;
  bool get isquantityValid =>
      quantity != null && quantity! > 5 && quantity! <= 10;
  String get QuantityMessage =>
      isquantityValid ? "Valid" : "qauntity must between 5 to 10";
  Color get quantityMessageColor =>
      isquantityValid ? Colors.green : Colors.red;

  // TODO Task 2.2 : add the selected category state
  GroceryCategory itemCategory = GroceryCategory.fruit;

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isquantityValid && isValueValid;

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    if(!isFormValid) return;
    final newgrocery = Grocery(name: itenName, quantity:quantity!, category: itemCategory) ;
    widget.onCreated(newgrocery);
    Navigator.pop(context);
    //  2 - Send it back to the GroceryScreen and close the form
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onQauntityChanged(String newQauntity) {
    setState(() {
      quantityInput = newQauntity;
    });
  }

  void onNameChanged(String newValue) {
    setState(() {
      itenName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          TextField(
            decoration: InputDecoration(label: Text("Quantity")),
            onChanged: onQauntityChanged,
          ),
          if (showQuantityMessage)
            Text(
              QuantityMessage,
              style: TextStyle(color: quantityMessageColor),
            ),

          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<GroceryCategory>(
            value: itemCategory,
            items: [
              for (final category in GroceryCategory.values)
                DropdownMenuItem(
                  value: category,
                  child: Row(
                    children: [
                      Container(width: 20, height: 20, color: category.color),
                      SizedBox(width: 10),
                      Text(category.label),
                    ],
                  ),
                ),
            ],
            onChanged: (newCategory) {
              if (newCategory == null) {
                return;
              }
              setState(() {
                itemCategory = newCategory;
              });
            },
          ),

          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(onPressed: isFormValid? onCreate: null, child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
