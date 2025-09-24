import 'package:flutter/material.dart';

import '../../../../../engine/entite/Physical/commentaire_model.dart';
import '../../../../../engine/entite/Physical/facture.dart';
import '../../../../../engine/entite/Physical/user.dart';
import '../../../../../utils/my_style.dart';

class WebCommentaireWidget extends StatelessWidget {
  final Facture facture;
  final User user;
  final String? fromEntreprise;
  final List<CommentaireModel> commentaires;
  const WebCommentaireWidget({
    super.key,
    required this.facture,
    required this.user,
    required this.fromEntreprise,
    required this.commentaires,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (commentaires.isNotEmpty &&
            user.type_user_id > 1 &&
            fromEntreprise != null &&
            !facture.isDeleted) ...{
          Align(
            alignment: Alignment.topCenter,
            child: Text(
              "Commentaire(s)",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: MyStyle.night,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),

          // Utilisation de List.generate pour générer les widgets
          Column(
            children: List.generate(
              commentaires.length,
              (index) {
                CommentaireModel commentaire = commentaires[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Container(
                     width: MediaQuery.of(context).size.width * 0.6,
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border(
                        left: BorderSide(color: MyStyle.night, width: 4),
                      ),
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: 0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: MyStyle.night,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              child: Text(
                                commentaire.typeAction,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.033,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              commentaire.commentaire,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: MyStyle.night,
                                fontWeight: FontWeight.w600,
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.03,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(
            height: 20,
          ),
        },
      ],
    );
  }
}
