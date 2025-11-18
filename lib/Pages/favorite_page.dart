import 'package:flutter/material.dart';

class FavoritePage extends StatelessWidget {
	const FavoritePage({Key? key}) : super(key: key);

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(
        title: const Text(
          "Favorite",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
			body: const Center(child: Text('Favorite Page')),
		);
	}
}
