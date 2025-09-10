import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_basic_examples/favourite/favourite_provider.dart';
import 'package:provider_basic_examples/favourite/selected_favourite_screen.dart';

// Stateful widget
// class FavouriteScreen extends StatefulWidget {
//   const FavouriteScreen({super.key});

//   @override
//   State<FavouriteScreen> createState() => _FavouriteScreenState();
// }

// class _FavouriteScreenState extends State<FavouriteScreen> {
//   List<int> addItem = [];

//   @override
//   Widget build(BuildContext context) {
//     print("App Build");
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text('Favourite App', style: TextStyle(color: Colors.white)),
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: ListView.builder(
//               itemCount: 100,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   onTap: () {
//                     if (addItem.contains(index)) {
//                       addItem.remove(index);
//                     } else {
//                       addItem.add(index);
//                     }
//                     setState(() {});
//                   },
//                   title: Text('List $index'),
//                   subtitle: Text('This is a list subtitle'),
//                   trailing: Icon(
//                     addItem.contains(index)
//                         ? Icons.favorite
//                         : Icons.favorite_outline,
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

//Provider
// class FavouriteScreen extends StatefulWidget {
//   const FavouriteScreen({super.key});

//   @override
//   State<FavouriteScreen> createState() => _FavouriteScreenState();
// }

// class _FavouriteScreenState extends State<FavouriteScreen> {
//   List<int> addItem = [];

//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<FavouriteProvider>(context);

//     print("App Build");
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text('Favourite App', style: TextStyle(color: Colors.white)),
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: ListView.builder(
//               itemCount: 100,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   onTap: () {
//                     if (provider.addItem.contains(index)) {
//                       provider.deselectItem(index);
//                     } else {
//                       provider.selectItem(index);
//                     }
//                     setState(() {});
//                   },
//                   title: Text('List $index'),
//                   subtitle: Text('This is a list subtitle'),
//                   trailing: Icon(
//                     provider.addItem.contains(index)
//                         ? Icons.favorite
//                         : Icons.favorite_outline,
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

//Consumer in Provider
class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    print("App Build");
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text('Favourite App', style: TextStyle(color: Colors.white)),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SelectedFavouriteScreen(),
                ),
              );
            },
            child: Icon(Icons.favorite, color: Colors.white),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return Consumer<FavouriteProvider>(
                  builder: (context, value, child) {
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
