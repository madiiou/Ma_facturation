import 'package:flutter/material.dart';
import '../../../../../engine/entite/Physical/qunatite_livree_model.dart';
import '../../../../../utils/my_style.dart';

class DetailProduitItem extends StatelessWidget {
  final QunatiteLivreeModel qunatiteLivreeModel;
  final String title;

  const DetailProduitItem({
    super.key,
    required this.qunatiteLivreeModel,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.1,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: MyStyle.night,
              spreadRadius: 0,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: MyStyle.night,
                  fontSize: MediaQuery.of(context).size.width * 0.035,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    qunatiteLivreeModel.quantiteCarton == -1
                        ? "${qunatiteLivreeModel.quantiteUnite}"
                        : "${qunatiteLivreeModel.quantiteUnite}/${qunatiteLivreeModel.quantiteCarton}",
                    style: TextStyle(
                      color: MyStyle.night,
                      fontSize: MediaQuery.of(context).size.width * 0.035,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: MyStyle.night,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 20),
                        child: Text(
                          qunatiteLivreeModel.quantiteCarton == -1
                        ? "Pièce"
                        : "Pièce/Carton ",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.035,
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic),
                        ),
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
