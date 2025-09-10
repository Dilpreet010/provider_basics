import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_basic_examples/favourite/favourite_provider.dart';

class SelectedFavouriteScreen extends StatefulWidget {
  const SelectedFavouriteScreen({super.key});

  @override
  State<SelectedFavouriteScreen> createState() =>
      _SelectedFavouriteScreenState();
}

class _SelectedFavouriteScreenState extends State<SelectedFavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text('Favourite App', style: TextStyle(color: Colors.white)),
        actions: [],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Consumer<FavouriteProvider>(
              builder: (context, value, child) {
                return ListView.builder(
                  itemCount: value.addItem.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      onTap: () {
                        if (value.addItem.contains(index)) {
                          value.deselectItem(index);
                        } else {
                          value.selectItem(index);
                        }
                      },
                      title: Text('List $index'),
                      subtitle: Text('This is a list subtitle'),
                      trailing: Icon(
                        value.addItem.contains(index)
                            ? Icons.favorite
                            : Icons.favorite_outline,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
