import 'dart:convert';

import 'package:http/http.dart' as http;

import '../engine/interface/Observer.dart';

class SendRequest {
  var _clientreq;
  late Observer modelObserver;
  String hostapi = "apistock.wiseandwinner.com";
  String paramtoken =
      "WW_SJKrh6Zjhkfb1KJLHbgjgkKEHJBgh0EJKLghjLEZKUHg6EZKJhbgbnZILIUHTbwcqfcekhAUYRhjgbfgjkerklUIZGHJF6ZLKhgelhjEZ9EZLkjhgfjAZBXCVQZKerJUZJe0Zirj8Zjr1JfgbngjLEZ/JhUYZAGBvgjlhkZ9AKLRh";
  String token_auth =
      "ENCR_WWmqlsiejrtLMKSJHBghjlb7ZLzjhnmlgkhjZ9LkhjtnmlgjmZILKnfgbngklj.mlekjtmljhLKJHZLJHGr5ZKJLhgmklMLEJKlkjngmlkrgjKBLJZESKUYGSFkghb8ZALhjtljkngiomAIOUZUrlgbvbgiuoLUIZLYrthjfgiomLKUZGHbg8ZLKhrlgtoimJGSDEvbzaioemih54AZklmjgkjlmgklmfjkkn,lfgmkljrijoKJLZLRbgvjlkehiomjgmijJKLZMLIHILjgfomirijomgfjnkgiroilhujerjklmeiluhjgkljhmgjkl.reklghrliuLIAZUUYRhfZ7LKEHgljrmioaoipiuhghjb56ZIOukzrfhjklgjdiugrbIULAZUGHRFljkrgjklmthiomIOUEZHNGnerlmihjljkHLIEJK==eiotuiopmUHEJLiuhtiourtyghfIUOZGUY1JKHvngriouhiuhrglhk.ZKJZHoiue6_WWENCR";
  SendRequest(Observer model) {
    modelObserver = model;
  }
  senderImgPost(String url, Map<String, dynamic> bodyData, String type) {
    try {
      _clientreq = http.Client();
      bodyData[paramtoken] = token_auth;
      _clientreq
        ..post(Uri.https(hostapi, url), body: bodyData).then((response) {
          if (response.statusCode == 200) {
            var dataResp = response.body;
            this
                .modelObserver
                .updateObservateur([dataResp.toString().trim()], type);
          } else {
            //erreur url
            return false;
          }
        });
    } catch (e) {
      return false;
    } finally {
      _clientreq.close();
    }
  }

  Future<bool> senderPost(String url, var bodyData, String type,
      {isselectedRequest: false}) async {
    try {
      bodyData[paramtoken] = token_auth;
      _clientreq = http.Client();
      var response =
          await this._clientreq.post(Uri.https(hostapi, url), body: bodyData);

      if (response.statusCode == 200) {
        if (isselectedRequest) {
          List<dynamic> dataResp =
              new List<dynamic>.from(json.decode(response.body));

          modelObserver.updateObservateur(dataResp, type);
        } else {
          var dataResp = response.body;

          modelObserver.updateObservateur([dataResp.toString().trim()], type);
          // Vérifier si la taille de la réponse n'est pas supérieure à 1
          if (response.body.length != 9) {
            return true;
          }
        }
      } else {
        // ERREUR URL
        return false; // La requête a échoué, renvoyer false
      }
    } catch (e) {
      return false; // Une erreur s'est produite lors de l'envoi de la requête, renvoyer false
    } finally {
      _clientreq.close();
    }

    return false; // Par défaut, renvoyer false si aucune condition n'est remplie
  }
}
