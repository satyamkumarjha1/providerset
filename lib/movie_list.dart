import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:providerset/providers/movie_provider.dart';

class MovieList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var favorite = context.watch<MovieProvider>().favoriteList;

    return Scaffold(
      appBar: AppBar(
        title: Text("Favorite Movie List"),
      ),
      body: ListView.builder(
        itemCount: favorite.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            title: Text(
              "Movie - ${favorite[index]}",
            ),
            trailing: TextButton(
              onPressed: () {
                context.read<MovieProvider>().removetoList(favorite[index]);
              },
              child: Text(
                "Remove",
                style: TextStyle(color: Colors.red),
              ),
            ),
          );
        },
      ),
    );
  }
}
