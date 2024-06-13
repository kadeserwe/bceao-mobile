import 'package:flutter/material.dart';
import '../../../../core/assets.dart';

class Categorie {
  ///
  Categorie({
    required this.id,
    required this.label,
    required this.icon,
    this.bgColor,
    this.iconColor,
  });
  late String id;
  late String label;
  late String icon;
  late Color? bgColor;
  late Color? iconColor;

  Categorie.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    label = json['label'];
    icon = json['icon'];
    bgColor = json['bgColor'];
    iconColor = json['iconColor'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['label'] = label;
    data['icon'] = icon;
    data['bgColor'] = bgColor;
    data['iconColor'] = iconColor;
    return data;
  }

  /// Prédéfinis
  static List<Categorie> defaultListe = [
    Categorie(
        id: "1",
        label: "Factures",
        icon: Images.iconsFacture,
        bgColor: const Color(0xFFEDB37E)),
    Categorie(
        id: "2",
        label: "Cash",
        icon: Images.iconsCash,
        bgColor: const Color(0xFFAFCCA1)),
    Categorie(
        id: "3",
        label: "Restaurants",
        icon: Images.iconsRestaurant,
        bgColor: const Color(0xFF92B0EA)),
    Categorie(
        id: "4",
        label: "Shopping",
        icon: Images.iconsShopping,
        bgColor: const Color(0xFF95A3D3)),
    Categorie(
        id: "5",
        label: "Loisirs",
        icon: Images.iconsLoisir,
        bgColor: const Color(0xFF9DDDD5)),
    Categorie(
        id: "6",
        label: "Alimentation",
        icon: Images.iconsAlimentation,
        bgColor: const Color(0xFFFC8D94)),
    Categorie(
        id: "7",
        label: "Santé",
        icon: Images.iconsSante,
        bgColor: const Color(0xFFF2A9CE)),
    Categorie(
        id: "8",
        label: "Logement",
        icon: Images.iconsLogement,
        bgColor: const Color(0xFFF09EBC)),
    Categorie(
        id: "9",
        label: "Transferts",
        icon: Images.iconsTransfert,
        bgColor: const Color(0xFFF2C374)),
    Categorie(
        id: "10",
        label: "Transactions",
        icon: Images.iconsTransaction,
        bgColor: const Color(0xFF79A6FC)),
    Categorie(
        id: "11",
        label: "Soins  personnels",
        icon: Images.iconsSoinspersonnel,
        bgColor: const Color(0xFFA3B6DA)),
    Categorie(
        id: "12",
        label: "Budget",
        icon: Images.iconsBudget,
        bgColor: const Color(0xFF9ACED9)),
    Categorie(
        id: "13",
        label: "Economies",
        icon: Images.iconsEconomie,
        bgColor: const Color(0xFFD3A7DA)),
    Categorie(
        id: "14",
        label: "Transports",
        icon: Images.iconsTransport,
        bgColor: const Color(0xFFFFAA99)),
    Categorie(
        id: "15",
        label: "Voyage",
        icon: Images.iconsVoyage,
        bgColor: const Color(0xFFC8AD98)),
    Categorie(
        id: "16",
        label: "Dépenses religieuses",
        icon: Images.iconsDepensereligieuse,
        bgColor: const Color(0xFFEDB37E)),
    Categorie(
        id: "17",
        label: "Dons",
        icon: Images.iconsDon,
        bgColor: const Color(0xFFFFAA99)),
    Categorie(
        id: "18",
        label: "Education",
        icon: Images.iconsEducation,
        bgColor: const Color(0xFFAFCCA1)),
    Categorie(
        id: "19",
        label: "Autres",
        icon: Images.iconsAutre,
        bgColor: const Color(0xFFCDD0CD)),
  ];
}
