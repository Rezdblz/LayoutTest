import 'package:flutter/material.dart';
import 'package:ssm1/pages/detail_page.dart';
import 'package:ssm1/pages/model/tourism_place.dart';
import 'package:ssm1/tourism_place_list.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wisata Surabaya'),
      ),
      body: ListView.builder(
          itemBuilder: (context,index){
            final TourismPlace place= tourismPlaceList[index];
            return InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context){
                  return DetailPage(place: place);
                }));
              },
              child: listItem(place),
            );
          },
        itemCount: tourismPlaceList.length,
      ),
    );
  }
}

Widget listItem(TourismPlace place){
  return Card(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget> [
        Expanded(
          flex: 1,
          child: Image.asset(place.imageAsset),
        ),
        Expanded(
          flex: 2,
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    place.name,
                    style: const TextStyle(fontSize:16.0),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(place.location),
                ],
              ),
            )
        )
      ],
    ),
  );
}