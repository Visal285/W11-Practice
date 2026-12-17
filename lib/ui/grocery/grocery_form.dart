  import 'package:flutter/material.dart';
  import 'package:flutter/services.dart';
  import 'package:grocery_project/models/grocery.dart';

  class GroceryForm extends StatefulWidget {
    const GroceryForm({super.key});

    @override
    State<GroceryForm> createState() => _GroceryFormState();
  }

  class _GroceryFormState extends State<GroceryForm> {
    String itenName = "";

    bool get showMessage => itenName.isNotEmpty;
    bool get isValueValid => itenName.length >= 5;

    String get messageText =>
        isValueValid ? "Valid" : "title must be at least 5 characters long";

    Color get messageColor => isValueValid ? Colors.green : Colors.red;
     // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)

    String quantity = "";

    bool get showQuantityMessage => quantity.isNotEmpty;
    bool get isQuantityValid =>
        int.tryParse(quantity) != null &&
        int.parse(quantity) >= 5 &&
        int.parse(quantity) <= 10;

    String get quantityMessageText =>
        isQuantityValid ? "Valid" : "Quantity must be between 5 and 10";

    Color get quantityMessageColor =>
        isQuantityValid ? Colors.green : Colors.red;
    

    // TODO Task 2.2 : add the selected category state
    GroceryCategory? selectedCategory;

    // TODO Task 2.3 : add a getter isFormValid
    bool get isFormValid =>
        isValueValid &&
        isQuantityValid &&
        selectedCategory != null;

    void onCreate() {
      // TODO Task 2.4 :
      //  1 - Create a grocery with the name, quantity and category
      //  2 - Send it back to the GroceryScreen and close the form
      if (!isFormValid) return;

      final grocery = Grocery(
        name: itenName,
        quantity: int.parse(quantity),
        category: selectedCategory!,
      );
      Navigator.pop(context, grocery);
    }

    void onCancel() {
      // Close the modal
      Navigator.pop(context);
    }

    void onNameChanged(String newValue) {
      setState(() {
        itenName = newValue;
      });
    }

    void onQuantityChanged(String newValue) {
      setState(() {
        quantity = newValue;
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

            TextField(
              decoration: const InputDecoration(label: Text("Quantity")),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: onQuantityChanged,
            ),
            if (showQuantityMessage)
              Text(
                quantityMessageText,
                style: TextStyle(color: quantityMessageColor),
              ),

            // TODO Task 2.2 : add the category DropdownButton
            DropdownButtonFormField<GroceryCategory>(
              decoration: const InputDecoration(labelText: "Category"),
              initialValue: selectedCategory,
              items: GroceryCategory.values
                  .map(
                    (category) => DropdownMenuItem(
                      value: category,
                      child: Text(category.label),
                    ),
                  )
                  .toList(),
              onChanged: (category) {
                setState(() {
                  selectedCategory = category;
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
                ElevatedButton(
                  onPressed: isFormValid ? onCreate : null,
                  child: Text("Create"),
                ),
              ],
            ),
          ],
        ),
      );
    }
  }
