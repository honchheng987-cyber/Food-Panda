// import 'package:flutter/material.dart';

// class DetailScreen extends StatefulWidget {
//   // const DetailScreen({super.key});

//   int counter;

//   DetailScreen(this.counter, {super.key});

//   @override
//   State<DetailScreen> createState() => _DetailScreenState();
// }

// class _DetailScreenState extends State<DetailScreen> {
//   final int _counter = 0;

// ignore_for_file: must_be_immutable

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Detail Screen")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             FilledButton(
//               onPressed: () {
//                 setState(() {
//                   widget.counter--;
//                 });
//               },
//               child: Text("Decrease"),
//             ),
//             FilledButton(
//               onPressed: () {
//                 setState(() {
//                   widget.counter++;
//                 });
//               },
//               child: Text("Increase"),
//             ),
//             Text("Counter: ${widget.counter}"),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:food_panda/state_module/url_util.dart';
import 'product_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DetailScreen extends StatefulWidget {
   ProductModel item;

   // ignore: use_key_in_widget_constructors
   DetailScreen(this.item);

 @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final item = this.widget.item;

    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: _buildBody(),
      
    );
  }
      // actions: [
      //   IconButton(
      //     onPressed: (){
      //       context.read<CounterLogic>().decrease();
      //    },
      //      icon: Icon(Icons.remove)
      //     ),
      //   IconButton(
      //     onPressed: (){
      //       context.read<CounterLogic>().increase();
      //     },
      //      icon: Icon(Icons.add)
      //     ),
      // ],
      /*body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            FilledButton(
              onPressed: () {
                // setState(() {
                //   this.widget.counter--;
                // });
                context.read<CounterLogic>().decrease();
              },
              child: Text("Decrease"),
            ),
            const SizedBox(height: 5), // FilledButton
            FilledButton(
              onPressed: () {
                // setState(() {
                //   this.widget.counter++;
                // });
                context.read<CounterLogic>().increase();
              },
              child: Text("Increase"),
            ),
            const SizedBox(height: 5), // FilledButton
            Text("Counter: $cnt"),
          ],
        ), // Column
      ), */// Center
  //   body: SingleChildScrollView(
  //     physics: BouncingScrollPhysics(),
  //     child: Column(
  //       children: [
  //         _buildSlideshow(item.images),
  //         Padding(
  //           padding:const EdgeInsets.symmetric(horizontal: 8) ,
  //           child: Card(
  //             child:  ListTile(
  //             leading:  FaIcon(FontAwesomeIcons.cartShopping),
  //             title: Text(item.title),
  //           ),
  //         ),
  //       ),
  //       Padding(
  //         padding:const EdgeInsets.symmetric(horizontal: 8),
  //         child: Card(child: ListTile(title: Text(item.description),
  //         ),
  //       ),
  //     ),
  //     Padding(
  //       padding:const EdgeInsets.symmetric(horizontal: 8),
  //       child: Card(
  //         child: ListTile(leading: FaIcon(FontAwesomeIcons.dollarSign),
  //         title: Text("USD ${item.price.toStringAsFixed(2)}"),
  //       ), 
  //     ),
  //     ),
  //       Padding(
  //       padding:const EdgeInsets.symmetric(horizontal: 8),
  //       child: Card(
  //         child: ListTile(
  //         leading: Icon(Icons.text_fields),
  //         title: Text("In ${item.category.name} Category"),
  //       ), 
  //     ),
  //     ),
  //       ],
  //     ),
  //    // style: TextStyle(fontSize: 18 + cnt.toDouble())
  //     ),
    
  // }

  Widget _buildBody(){

    double screenWidth = MediaQuery.of(context).size.width;

  return SingleChildScrollView(
    physics: BouncingScrollPhysics(),
    padding:  EdgeInsets.symmetric(
      horizontal: screenWidth > 1000 ? (screenWidth - 1000) / 2 : 8,
    ),
    child:  _buildContent(),
  );
  
}
  final _urlUtil = UrlUnntil();

  Widget _buildContent() {
  final item = this.widget.item;
  return Column(
        children: [
          _buildSlideshow(item.images),
          Padding(
            padding:const EdgeInsets.symmetric(horizontal: 8) ,
            child: Card(
              child:  ListTile(
              leading:  FaIcon(FontAwesomeIcons.cartShopping),
              title: Text(item.title),
            ),
          ),
        ),
        Padding(
          padding:const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FilledButton.icon(
                onPressed:(){
                  final phone = "+85512666777";
                  _urlUtil.open("tel:$phone");
                  },
                  label: Text("Contact Seller"),
                  icon: Icon(Icons.call),
              ),
              FilledButton.icon(
                onPressed: (){
                  final map ="https://www.google.com/maps/place/City+Mall/@11.5579841,104.9092774,15z";
                  _urlUtil.open(map);
                },
                label: Text("Find Location"),
                icon: Icon(Icons.pin_drop),
              ),
            ],
          ),
        ),
        Padding(
          padding:const EdgeInsets.symmetric(horizontal: 8),
          child: Card(
            child: ListTile(title: Text(item.description),
          ),
        ),
      ),
      Padding(
        padding:const EdgeInsets.symmetric(horizontal: 8),
        child: Card(
          child: ListTile(leading: FaIcon(FontAwesomeIcons.dollarSign),
          title: Text("USD ${item.price.toStringAsFixed(2)}"),
        ), 
      ),
      ),
        Padding(
        padding:const EdgeInsets.symmetric(horizontal: 8),
        child: Card(
          child: ListTile(
          leading: Icon(Icons.text_fields),
          title: Text("In ${item.category.name} Category"),
        ), 
      ),
      ),
        ],
      );
     // style: TextStyle(fontSize: 18 + cnt.toDouble())
       // Column
}
  
  Widget _buildSlideshow(List<String> images) {
  return CarouselSlider.builder(
    itemCount: images.length,
    options: CarouselOptions(
      aspectRatio: 4 / 3,viewportFraction: 0.8,),
    itemBuilder: (context, index, viewIndex) {
      final item = images[index];
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8), // កែសម្រួលពី BorderRadiusGeometry មក BorderRadius
          child: CachedNetworkImage(
            imageUrl: item,
            placeholder: (context, url) => Container(color: Colors.grey),
            errorWidget: (context, url, error) => Container(color: Colors.grey.shade800),
            width: double.maxFinite,
            fit: BoxFit.cover,
          ),
        ),
      );
    },
  );
}
}