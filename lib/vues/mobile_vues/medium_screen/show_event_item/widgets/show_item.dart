import 'package:flutter/material.dart';
import '../../../../../engine/entite/Physical/produit.dart';
import '../../../../../utils/my_style.dart';

// ignore: must_be_immutable
class ShowItem extends StatefulWidget {
  final Produit produit;
  final List<String> options;
  final Function(String?)? onMethodChanged;
  final Function() onAdd;
  final Function() onRemove;
  String selectedMethod;

  ShowItem({
    Key? key,
    required this.produit,
    required this.options,
    required this.onMethodChanged,
    required this.onAdd,
    required this.onRemove,
    this.selectedMethod = "unite",
  }) : super(key: key);

  @override
  _ShowItemState createState() => _ShowItemState();
}

class _ShowItemState extends State<ShowItem> {
  int quantityCommanded = 0;
  String basePath = "https://apistock.wiseandwinner.com/Images/Produits";
  String selectedValue = "..."; // Option par défaut

  @override
  void initState() {
    super.initState();
    selectedValue = "...";
  }

  void addQuantity() {
    if (selectedValue != '...') {
      setState(() {
        quantityCommanded++;
      });
      widget.onAdd();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez ...")),
      );
    }
  }

  void removeQuantity() {
    if (selectedValue != '...' && quantityCommanded > 0) {
      setState(() {
        quantityCommanded--;
      });
      widget.onRemove();
    } else if (selectedValue == '...') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez ...")),
      );
    }
  }

  void updateMethod(String? newMethod) {
    setState(() {
      widget.selectedMethod = newMethod ?? widget.selectedMethod;
      selectedValue = widget.selectedMethod;
      quantityCommanded =
          0; // Réinitialise la quantité à 0 lors du changement de méthode
    });
    widget.onMethodChanged?.call(widget.selectedMethod);
  }

  @override
  Widget build(BuildContext context) {
    final List<String> optionsWithDefault = ['...', ...widget.options];

    return Column(
      children: [
        Container(
          height: MediaQuery.of(context).size.height * 0.13,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: MyStyle.antiflashWhite,
          ),
          child: Row(
            children: [
              Flexible(
                flex: 3,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: Container(
                    height: MediaQuery.of(context).size.height * 0.13,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: widget.produit.image == "Image"
                            ? const AssetImage(
                                    "assets/images/produits/ordinateur.jpg")
                                as ImageProvider
                            : NetworkImage("$basePath/${widget.produit.image}"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              Flexible(
                flex: 7,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.produit.designation,
                        style: TextStyle(
                          color: MyStyle.night,
                          fontWeight: FontWeight.bold,
                          fontSize: MediaQuery.of(context).size.height >= 1000
                              ? 22
                              : 16,
                        ),
                      ),
                      Row(
                        children: [
                          DropdownButton<String>(
                            value: selectedValue,
                            onChanged: (String? newValue) {
                              updateMethod(newValue);
                            },
                            items: optionsWithDefault
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: selectedValue != '...'
                                    ? removeQuantity
                                    : null, // Désactiver si aucune méthode n'est sélectionnée
                                icon: const Icon(Icons.remove),
                              ),
                              Text(quantityCommanded.toString()),
                              IconButton(
                                onPressed: selectedValue != '...'
                                    ? addQuantity
                                    : null, // Désactiver si aucune méthode n'est sélectionnée
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
