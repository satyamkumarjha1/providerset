import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:providerset/movie_list.dart';
import 'package:providerset/providers/movie_provider.dart';

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var favorite = context.watch<MovieProvider>().favoriteList;
    print(favorite);
    return Scaffold(
      appBar: AppBar(
        title: Text('Choose Movies ${favorite.length}'),
      ),
      body: ListView.builder( 
        itemCount: 40,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            title: Text('Movies $index'),
            trailing: GestureDetector(
                onTap: () {
                  if (!favorite.contains(index)) {
                    context.read<MovieProvider>().addtoList(index);
                  } else {
                    context.read<MovieProvider>().removetoList(index);
                  }
                },
                child: Icon(
                  Icons.favorite,
                  color: favorite.contains(index) ? Colors.red : Colors.grey,
                )),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MovieList()),
          );
        },
        child: Icon(Icons.check),
      ),
    );
  }
}
