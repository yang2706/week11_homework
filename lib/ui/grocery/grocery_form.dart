import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../../models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  
  String itenName = "";
  String quantity = "";
  
  bool get showMessage => itenName.isNotEmpty;
  bool get quantityInput => quantity.isNotEmpty;

  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;
  Color get QuantityColor => isQuantityValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  
  int get quantityConverted => int.tryParse(quantity) ?? 0;
  String get quantityMessage => isQuantityValid ? "Valid" : "Quantity must be between 5 and 10";
  bool get isQuantityValid => quantityConverted >= 5 && quantityConverted <= 10;
  void onQuantityChanged(String newQuantity){
    setState(() {
      quantity = newQuantity;
    });
  }

  // TODO Task 2.2 : add the selected category state
  
  String selectedCategory = "";

  void onCategoryChanged(String? newCategory) {
    setState(() {
      selectedCategory = newCategory ?? "";
    });
  }

    // TODO Task 2.3 : add a getter isFormValid
  
  bool get isFormValid => isValueValid && isQuantityValid && selectedCategory.isNotEmpty;

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form
    final newGrocery = Grocery(name: itenName,
    quantity: quantityConverted,
    category: GroceryCategory.values.firstWhere(
      (category) => category.name == selectedCategory,
    ),
    );
    Navigator.pop(context, newGrocery);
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
            onChanged: onQuantityChanged,
            keyboardType: TextInputType.number,
             
          ),
          if (quantityInput)
              Text(quantityMessage, style: TextStyle(color: QuantityColor),),
          
          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<String>(
            value: selectedCategory.isEmpty ? null : selectedCategory,
            hint: const Text("Select a category"),
            isExpanded: true,
            items: GroceryCategory.values
                .map(
                  (category) => DropdownMenuItem<String>(
                    value: category.name,
                    
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          color: category.color,
                        ),
                        const SizedBox(width: 8),
                        Text(category.name),
                      ],
                    ),
                    
                  ),
                )
                .toList(),
            onChanged: onCategoryChanged,
          ),

          Spacer(),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              
              ElevatedButton(onPressed: isFormValid ? onCreate : null, child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
