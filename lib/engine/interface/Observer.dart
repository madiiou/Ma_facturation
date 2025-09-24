import 'Observateur.dart';

abstract class Observer {
    void addObservateur(Observateur obs);
    void updateObservateur(var liste, String type);
}