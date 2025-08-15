import 'package:flutter/material.dart';

import '../../controller/ApiController.dart';
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final Getgrocery getGrocery = Getgrocery();
  @override
  void initState() {
    super.initState();
    fetchfruits();
  }

  void fetchfruits() async {
    await getGrocery.fetchdada();

    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    final categories = getGrocery.grocery;
    int index =0;
    return Placeholder();
  }
}
