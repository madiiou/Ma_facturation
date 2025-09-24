import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;

import '../../../../model/Model.dart';

class MesWidgets {
  late BuildContext _context;
  late var _plateform;
  late double _taille;

  MesWidgets(BuildContext context, platform, Model model) {
    _context = context;
    _plateform = platform;
    _taille = MediaQuery.of(_context).size.width - 100;
  }
  getSizeScreen() {
    return _taille + 100;
  }

  Future<void> simpleDialogSansText(BuildContext cont, callbackdialog) async {
    return showDialog(
        context: cont,
        barrierDismissible: false,
        useRootNavigator: false,
        builder: (BuildContext context) {
          callbackdialog(context);
          return const Row(
            children: [
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    CircularProgressIndicator(
                        backgroundColor: Colors.white, strokeWidth: 5.0),
                  ],
                ),
              ),
            ],
          );
        });
  }

  Future<void> simpleAlert(String title, String desc) async {
    return showDialog(
        context: _context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return SimpleDialog(
            title: mytexte(title, color: Colors.deepPurple),
            contentPadding: const EdgeInsets.all(10.0),
            children: <Widget>[
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const CircularProgressIndicator(
                        backgroundColor: Colors.deepPurple),
                    const Padding(
                      padding: EdgeInsets.only(top: 20.0),
                    ),
                    mytexte(desc, color: Colors.deepPurple),
                  ],
                ),
              )
            ],
          );
        });
  }

  alerte(
      String titre, String textedesc, CallbackSiValider, BuildContext pcontext,
      {textbutton1 = "annuler", textbutton2 = "valider"}) async {
    return showDialog(
        context: pcontext,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
              title: mytexte(titre, color: Colors.deepPurple),
              content: mytexte(textedesc, color: Colors.black),
              //contentPadding: EdgeInsets.all(5.0),
              actions: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    mybuttontexte(textbutton1, () {
                      Navigator.pop(context);
                    }, colorTexte: Colors.deepPurple),
                    // SizedBox(width: MediaQuery.of(context).size.width/2),
                    mybuttontexte(textbutton2, () {
                      Navigator.pop(context);
                      CallbackSiValider();
                    }, colorTexte: Colors.deepPurple)
                  ],
                )
              ]);
        });
  }

  void snack(String texte, BuildContext context, {duration = 5}) {
    SnackBar snackBar = SnackBar(
      content: mytexte(texte, color: Colors.white),
      backgroundColor: Colors.deepPurple,
      duration: Duration(seconds: duration),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
    //Scaffold.of(context).showSnackBar(snackBar);
  }

  Widget profilUser(String initials, double large, double long,
      {colorfont = Colors.deepPurple,
      colortexte = Colors.white,
      fontsize = 18.0}) {
    return Container(
        child: SizedBox.fromSize(
      size: Size(large, long), // button width and height
      child: ClipOval(
        child: Material(
          color: colorfont, // button color
          child: InkWell(
            // splash color
            // onTap: () {}, // button pressed
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                mytexte(initials,
                    color: colortexte,
                    fontSize: fontsize,
                    fontWeight: FontWeight.w400), // text
              ],
            ),
          ),
        ),
      ),
    ));
  }

  Widget ligneVerticale({color = Colors.grey, height = 50.0}) {
    return Container(
      width: 1,
      height: height,
      color: color,
    );
  }

  Widget ligneHorizontaleAuto({color = Colors.grey, taille = 0.0}) {
    if (TargetPlatform.iOS == _plateform) {
      return Row(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 1.0),
            width: (taille != 0.0) ? taille - 60 : _taille / 1.5,
            child: Divider(
              color: color,
            ),
          )
        ],
      );
    } else {
      return Row(
        children: [
          Flexible(
            child: Container(
              margin: const EdgeInsets.only(top: 1.0),
              width: (taille != 0.0) ? taille : _taille / 1.2,
              child: Divider(
                color: color,
              ),
            ),
          )
        ],
      );
    }
  }

  Widget ligneHorizontale({color = Colors.black, taille = 0.0}) {
    return Row(
      children: [
        Flexible(
          child: SizedBox(
            width: (taille != 0.0) ? taille : _taille,
            child: Divider(
              color: color,
            ),
          ),
        )
      ],
    );
  }

  Widget ligneHorizontaleMotPass(double taille, {color = Colors.black}) {
    return Row(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 0.0),
          width: taille,
          child: Divider(
            color: color,
          ),
        )
      ],
    );
  }

  Widget formemotPasse(callback, double taille, String placehoder,
      TextInputType type, bool etatradio, callbackradio,
      {motpasse = false, titre = ''}) {
    return Row(
      children: [
        SizedBox(
          width: taille,
          child: buttonRadio(etatradio, callbackradio),
        ),
        SizedBox(
            width: _taille - taille,
            child: zoneSaisieMailPass(callback, placehoder,
                texteInputType: type, motpasse: motpasse, titre: titre)),
      ],
    );
  }

  Widget formemotPasseEmailConnexion(callback, double taille, String placehoder,
      TextInputType type, bool etatradio, callbackradio,
      {motpasse = false, titre = ''}) {
    return Row(
      children: [
        SizedBox(
          width: taille,
          child: buttonRadio(etatradio, callbackradio),
        ),
        SizedBox(
            width: _taille - (taille + 20),
            child: zoneSaisieMailPass(callback, placehoder,
                texteInputType: type, motpasse: motpasse, titre: titre)),
      ],
    );
  }

  Widget buttonRadio(etat, callback) {
    if (TargetPlatform.iOS == _plateform) {
      return CupertinoSwitch(
          value: etat,
          activeColor: Colors.deepPurple,
          onChanged: (bool b) {
            callback(b);
          });
    } else {
      return Switch(
          value: etat,
          inactiveTrackColor: Colors.grey,
          activeTrackColor: Colors.deepPurple,
          onChanged: (bool b) {
            callback(b);
          });
    }
  }

  Widget formeMail(
      callback, double taille, String indicateur, TextInputType type,
      {motpasse = false, titre = ''}) {
    return Container(
        child: zoneSaisieMailPass(callback, indicateur,
            texteInputType: type, motpasse: motpasse, titre: titre));
  }

  Widget formeSaisieUneLigne(
      callback, double taille, String indicateur, TextInputType type,
      {motpasse = false, titre = ''}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SizedBox(height: 10.0),
        SizedBox(
            width: _taille,
            child: zoneSaisie(callback, indicateur,
                texteInputType: type, motpasse: motpasse, titre: titre)),
      ],
    );
  }

  Widget zoneSelectionnerCodTel({codetel = ""}) {
    return SizedBox(
      height: 50.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 1,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(top: 10.0, left: 10.0),
                    child: Column(
                      children: [
                        (codetel == "")
                            ? const CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 12.0,
                                child: Icon(
                                  Icons.add_location_outlined,
                                  color: Colors.deepPurple,
                                  size: 20.0,
                                ),
                              )
                            : mytexte(codetel, color: Colors.deepPurple),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.only(top: 10.0, left: 0.0),
                    child: const Column(
                      children: [
                        Column(
                          children: [
                            Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Colors.deepPurple,
                              size: 25.0,
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget formeSaisieUneLigneDeuxColoneSelectCodNum(
      callbacknum,
      callback,
      double taille1,
      double taille2,
      String titre1,
      String titre2,
      TextInputType type1,
      TextInputType type2) {
    return Row(
      children: [
        SizedBox(
          width: taille1,
          child: InkWell(
              onTap: () {
                callbacknum();
              },
              child: zoneSelectionnerCodTel()),
        ),
        SizedBox(
            width: _taille - taille1,
            child: zoneSaisie(callback, titre2,
                texteInputType: type2, titre: titre2)),
      ],
    );
  }

  Widget formeSaisieUneLigneDeuxColone(
      callbacknum,
      callback,
      double taille1,
      double taille2,
      String titre1,
      String titre2,
      TextInputType type1,
      TextInputType type2,
      {interact = true}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
            width: taille1,
            margin: const EdgeInsets.only(right: 15.0),
            child: InkWell(
              onTap: () {
                callbacknum();
              },
              child: (interact)
                  ? zoneSelectionnerCodTel(codetel: titre1)
                  : mytexte(titre1,
                      color: Colors.deepPurple, fontWeight: FontWeight.w400),
            )),
        SizedBox(
            width: _taille - taille1,
            child: zoneSaisie(callback, titre2,
                texteInputType: type2, titre: titre2)),
      ],
    );
  }

  Widget zoneSaisieMailPass(callback, String indicateur,
      {etat = true,
      motpasse = false,
      titre = '',
      texteInputType = TextInputType.number}) {
    if (TargetPlatform.iOS == _plateform) {
      return CupertinoTextField(
        obscureText: motpasse,
        enabled: etat,
        keyboardType: texteInputType,
        placeholder: indicateur,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        onChanged: (String texteSaisie) {
          callback(texteSaisie);
        },
        onSubmitted: (String texteSaisie) {
          callback(texteSaisie);
        },
      );
    } else {
      return TextField(
        obscureText: motpasse,
        enabled: etat,
        keyboardType: texteInputType,
        decoration: InputDecoration(
          labelText: titre,
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: Colors.transparent)),
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: Colors.transparent)),
        ),
        onChanged: (String texteSaisie) {
          callback(texteSaisie);
        },
        onSubmitted: (String texteSaisie) {
          callback(texteSaisie);
        },
      );
    }
  }

  Widget zoneSaisie(callback, String indicateur,
      {etat = true,
      motpasse = false,
      titre = '',
      texteInputType = TextInputType.number}) {
    if (TargetPlatform.iOS == _plateform) {
      return Column(
        children: [
          CupertinoTextField(
            obscureText: motpasse,
            enabled: etat,
            keyboardType: texteInputType,
            placeholder: indicateur,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            onChanged: (String texteSaisie) {
              callback(texteSaisie);
            },
            onSubmitted: (String texteSaisie) {
              callback(texteSaisie);
            },
          ),
        ],
      );
    } else {
      return TextField(
        obscureText: motpasse,
        enabled: etat,
        keyboardType: texteInputType,
        decoration: InputDecoration(
          labelText: titre,
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: Colors.transparent)),
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: Colors.transparent)),
        ),
        onChanged: (String texteSaisie) {
          callback(texteSaisie);
        },
        onSubmitted: (String texteSaisie) {
          callback(texteSaisie);
        },
      );
    }
  }

  Widget mytexte(String data,
      {color = Colors.white,
      fontSize = 20.0,
      fontStyle = FontStyle.normal,
      textAlign = TextAlign.center,
      fontWeight = FontWeight.w500}) {
    if (TargetPlatform.iOS == _plateform) {
      return DefaultTextStyle(
          style: TextStyle(
              color: color,
              fontSize: fontSize,
              fontStyle: fontStyle,
              fontWeight: fontWeight),
          child: Text(
            formatHTML(data),
            textAlign: textAlign,
          ));
    } else {
      return Text(
        formatHTML(data),
        textAlign: textAlign,
        style: TextStyle(
            color: color,
            fontSize: fontSize,
            fontStyle: fontStyle,
            fontWeight: fontWeight),
      );
    }
  }

  Widget mybuttontexte(String str, calbackButton,
      {colorButton = Colors.white,
      colorTexte = Colors.black,
      elevationButton = 0.0,
      pfontSize = 14.0}) {
    if (TargetPlatform.iOS == _plateform) {
      return CupertinoButton(
        padding: const EdgeInsets.all(0.0),
        color: colorButton,
        onPressed: calbackButton,
        child: Card(
          elevation: elevationButton,
          child: mytexte(str, color: colorTexte, fontSize: pfontSize),
        ),
      );
    } else {
      return ElevatedButton(
        style: ButtonStyle(
          elevation: WidgetStateProperty.all(elevationButton),
          backgroundColor: WidgetStateProperty.all(colorButton),
        ),
        onPressed: calbackButton,
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          mytexte(str, color: colorTexte, fontSize: pfontSize),
        ]),
      );
    }
  }

  Widget mybutton(String str, calbackButton,
      {colorButton = Colors.deepPurple,
      colorTexte = Colors.white,
      ButtonPadhorizontal = 25.0,
      ButtonPadvertical = 10.0,
      elevationButton = 7.0,
      haseIcone = false,
      icon = Icons.lock_outline}) {
    if (TargetPlatform.iOS == _plateform) {
      return CupertinoButton(
        color: colorButton,
        padding: EdgeInsets.symmetric(
            horizontal: ButtonPadhorizontal, vertical: ButtonPadvertical),
        onPressed: calbackButton,
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          (haseIcone)
              ? IconButton(
                  icon: Icon(icon, color: colorTexte),
                  onPressed: () {
                    calbackButton();
                  })
              : Text(""),
          mytexte(str, color: colorTexte),
        ]),
      );
    } else {
      return ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(colorButton),
          padding: WidgetStateProperty.all(EdgeInsets.symmetric(
              horizontal: ButtonPadhorizontal, vertical: ButtonPadvertical)),
          elevation: WidgetStateProperty.all(elevationButton),
          shadowColor: WidgetStateProperty.all(colorButton),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
              const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(5.0),
                      topRight: Radius.circular(5.0),
                      bottomRight: Radius.circular(5.0),
                      bottomLeft: Radius.circular(5.0)),
                  side: BorderSide(color: Colors.white))),
        ),
        onPressed: calbackButton,
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          (haseIcone)
              ? IconButton(
                  icon: Icon(icon, color: colorTexte),
                  onPressed: () {
                    calbackButton();
                  })
              : Text(""),
          mytexte(str, color: colorTexte),
        ]),
      );
    }
  }

  Widget myslider() {
    if (TargetPlatform.iOS == _plateform) {
      return CupertinoSlider(
          value: 0.0,
          activeColor: Colors.black,
          min: 100.0,
          max: 1000.0,
          onChanged: null);
    } else {
      return const Slider(
          value: 0.0,
          min: 0.0,
          max: 100.0,
          inactiveColor: Colors.black,
          activeColor: Colors.pink,
          divisions: 4,
          onChanged: null);
    }
  }

  Widget mybuttonInCard(callback,
      {icone = Icons.compare_arrows,
      eleve = 5.0,
      colorcard = Colors.deepPurple,
      coloricone = Colors.white}) {
    return SizedBox(
      width: 100,
      child: Card(
        elevation: eleve,
        color: colorcard,
        child: IconButton(
          icon: Icon(icone, color: coloricone),
          onPressed: callback,
        ),
      ),
    );
  }

  Widget myOval(String str,
      {coloroval = Colors.white,
      colortext = Colors.deepPurple,
      sizex = 40.0,
      sizey = 40.0}) {
    return Container(
        margin: const EdgeInsets.only(top: 5.0, left: 3.0),
        child: SizedBox.fromSize(
          size: Size(sizex, sizey),
          // button width and height
          child: ClipOval(
            child: Material(
              color: coloroval,
              child: InkWell(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    // icon
                    mytexte(str, color: colortext, fontSize: 40.0), // text
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  Widget getEnteteBody(String val,
      {colorsfont = Colors.deepPurple, colors = Colors.white}) {
    return Container(
      decoration: BoxDecoration(
          color: colorsfont, borderRadius: BorderRadius.circular(30)),
      child: Padding(
          padding:
              const EdgeInsets.only(left: 15, right: 15, bottom: 8, top: 8),
          child: Row(
            children: [mytexte(val, color: colors)],
          )),
    );
  }

  Widget myIconButtonConteur(GestureTapCallback press, int numOfitem,
      {icon = Icons.add_alert_outlined,
      color = Colors.deepPurple,
      colorbox = Colors.grey,
      height = 46.0,
      width = 46.0,
      iconeSize = 24.0}) {
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: press,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(12.0),
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: colorbox.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: iconeSize),
          ),
          if (numOfitem != 0)
            Positioned(
              top: -3,
              right: 0,
              child: Container(
                height: 16.0,
                width: 16.0,
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  shape: BoxShape.circle,
                  border: Border.all(width: 1.5, color: Colors.white),
                ),
                child: Center(
                  child: Text(
                    "$numOfitem",
                    style: const TextStyle(
                      fontSize: 10.0,
                      height: 1,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            )
        ],
      ),
    );
  }

  Widget myBotButtonDefault(Function press, String text,
      {colorbutton = Colors.deepPurple}) {
    return SizedBox(
      width: double.infinity,
      height: 56.0,
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: colorbutton,
          disabledForegroundColor: colorbutton.withOpacity(0.38),
          elevation: 5,
          shape: const BeveledRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(10))),
        ),
        onPressed: press(),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18.0,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget myButtonRond(Function press, {icon = Icons.add, showShadow = false}) {
    return Container(
      height: 40.0,
      width: 40.0,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          if (showShadow)
            BoxShadow(
              offset: const Offset(0, 6),
              blurRadius: 10,
              color: const Color(0xFFB0B0B0).withOpacity(0.2),
            ),
        ],
      ),
      child: TextButton(
        child: const Text(''),
        onPressed: () {},
        /*padding: EdgeInsets.zero,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: press(),
        child: Icon(icon),*/
      ),
    );
  }

  Widget myFluttingActionButton(Function cback,
      {colorBack = Colors.deepPurple, iconBack = Icons.call}) {
    return FloatingActionButton(
      onPressed: () {
        cback();
      },
      backgroundColor: colorBack,
      child: Icon(iconBack),
    );
  }

  String formatHTML(html) {
    html = html.replaceAll('&lt;br /&gt;', ';\n');
    html = html.replaceAll('&quot;', '"');
    return html.replaceAll('\\', '');
  }

  Widget getSection({color = Colors.white, child = Text}) {
    return Container(
      margin: const EdgeInsets.only(top: 20.0),
      padding: const EdgeInsets.only(top: 20.0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: child,
    );
  }

  Widget RecherCher(BuildContext context, List<String> listItem) {
    return Container(
      width: MediaQuery.of(context).size.width - 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Autocomplete<String>(
              //size of liste elements
              optionsViewBuilder: (BuildContext context,
                  AutocompleteOnSelected<String> onSelected,
                  Iterable<String> options) {
                return Align(
                  alignment: Alignment.topLeft,
                  child: Material(
                    elevation: 2.0,
                    child: SizedBox(
                      height: 300.0,
                      child: ListView(
                        children: options
                            .map((String option) => GestureDetector(
                                  onTap: () {
                                    onSelected(option);
                                  },
                                  child: ListTile(
                                    title: Card(
                                        child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(option,
                                          style: const TextStyle(
                                              fontSize: 18,
                                              color: Colors.deepPurple)),
                                    )),
                                  ),
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                );
              },

              //text field param
              fieldViewBuilder: (BuildContext context,
                  TextEditingController textEditingController,
                  FocusNode focusNode,
                  VoidCallback onFieldSubmitted) {
                return TextFormField(
                  controller: textEditingController,
                  decoration: const InputDecoration(
                    hintText: '   Rechercher',
                    border: InputBorder.none,
                  ),
                  focusNode: focusNode,
                  onFieldSubmitted: (String value) {
                    onFieldSubmitted();
                  },
                  /* validator: (String value) {
                    if (!listItem.contains(value)) {
                      return '';
                    }
                    return null;
                  },*/
                );
              },
              //show list item
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text == '') {
                  return const Iterable<String>.empty();
                }
                return listItem.where((String option) {
                  return option.contains(textEditingValue.text.toLowerCase());
                });
              },
              //action
              onSelected: (String selection) {},
            ),
          ),
          IconButton(
              icon: const Icon(Icons.search, color: Colors.deepPurple),
              onPressed: () {}),
        ],
      ),
    );
  }

  showToast(BuildContext pcontext) {
    /*FToast fToast;
    fToast = FToast();
    fToast.init(pcontext);

    Widget toast = Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.0),
        color: Colors.deepPurple.withOpacity(0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.nfc, color: Colors.deepPurpleAccent),
          SizedBox(
            width: 12.0,
          ),
          this.mytexte("Fonctionnalité à venir", color:Colors.white, fontSize: 14.0),
        ],
      ),
    );

    fToast.showToast(
      child: toast,
      toastDuration: Duration(seconds: 3),
    );*/
  }
  Widget bannierText(String texte, BuildContext pcontext, callbackUpdate) {
    return Container(
      width: MediaQuery.of(pcontext).size.width,
      decoration: const BoxDecoration(
        color: Colors.deepPurple,
        shape: BoxShape.rectangle,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 7.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            mytexte(texte, color: Colors.white),
            mybutton("", callbackUpdate,
                ButtonPadvertical: 0.0,
                ButtonPadhorizontal: 0.0,
                haseIcone: true,
                icon: Icons.edit,
                colorButton: Colors.white,
                colorTexte: Colors.deepPurple,
                elevationButton: 3.0),
          ],
        ),
      ),
    );
  }

  Widget bannierTextViewStatic(
      String texte, BuildContext pcontext, callbackUpdate, int etatFleche) {
    return Container(
      width: MediaQuery.of(pcontext).size.width,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.2),
        shape: BoxShape.rectangle,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 3.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
                child: mytexte(texte,
                    color: Colors.black,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600)),
            mybutton("", callbackUpdate,
                ButtonPadvertical: 0.0,
                ButtonPadhorizontal: 0.0,
                haseIcone: true,
                icon: (etatFleche == 0)
                    ? Icons.keyboard_arrow_down_outlined
                    : Icons.keyboard_arrow_up,
                colorButton: Colors.white,
                colorTexte: Colors.deepPurple,
                elevationButton: 3.0),
          ],
        ),
      ),
    );
  }

  Widget bannierTextViewStaticReverse(
      String texte, BuildContext pcontext, callbackUpdate, int etatFleche) {
    return Container(
      width: MediaQuery.of(pcontext).size.width,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.2),
        shape: BoxShape.rectangle,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 3.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            mybutton("", callbackUpdate,
                ButtonPadvertical: 0.0,
                ButtonPadhorizontal: 0.0,
                haseIcone: true,
                icon: (etatFleche == 0)
                    ? Icons.keyboard_arrow_down_outlined
                    : Icons.keyboard_arrow_up,
                colorButton: Colors.white,
                colorTexte: Colors.deepPurple,
                elevationButton: 3.0),
            Flexible(
                child: mytexte(texte,
                    color: Colors.black,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget zoneSaisieViewStatic(callback, String indicateur,
      {etat = true, titre = '', maxline = 1}) {
    if (TargetPlatform.iOS == _plateform) {
      return Column(
        children: [
          CupertinoTextField(
            maxLines: maxline,
            enabled: etat,
            keyboardType: TextInputType.text,
            placeholder: indicateur,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            onChanged: (String texteSaisie) {
              callback(texteSaisie);
            },
            onSubmitted: (String texteSaisie) {
              callback(texteSaisie);
            },
          ),
        ],
      );
    } else {
      return TextField(
        maxLines: maxline,
        enabled: etat,
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
          labelText: titre,
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: Colors.transparent)),
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(width: 1, color: Colors.transparent)),
        ),
        onChanged: (String texteSaisie) {
          callback(texteSaisie);
        },
        onSubmitted: (String texteSaisie) {
          callback(texteSaisie);
        },
      );
    }
  }

  Widget formeViewStaticSaisieUneLigne(
      callback, double taille, String indicateur,
      {titre = '', maxligne = 1}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(width: 5.0),
        SizedBox(
            width: taille,
            child: zoneSaisieViewStatic(callback, indicateur,
                titre: titre, maxline: maxligne)),
      ],
    );
  }

  Widget bannierWithoutImageText(String texte, BuildContext pcontext) {
    return SizedBox(
      height: 60.0,
      child: Container(
        width: MediaQuery.of(pcontext).size.width,
        decoration: const BoxDecoration(
          color: Colors.deepPurple,
          shape: BoxShape.rectangle,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 7.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              mytexte(texte, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  alerteArticleIndiponible(
      String titre, String textedesc, CallbackSiValider, BuildContext pcontext,
      {textbutton = "Fermer"}) async {
    return showDialog(
        context: pcontext,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
              title: mytexte(titre, color: Colors.deepPurple),
              content: mytexte(textedesc, color: Colors.black),
              actions: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    mybuttontexte(textbutton, () {
                      Navigator.pop(context);
                    }, colorTexte: Colors.deepPurple),
                  ],
                )
              ]);
        });
  }

  void testConnexiontoAPI() {}
}
