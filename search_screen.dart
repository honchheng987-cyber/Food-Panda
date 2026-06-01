
// ignore_for_file: unused_local_variable, unused_element

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:food_panda/state_module/gridstyle_logic.dart';
import 'package:food_panda/state_module/product_service.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'product_model.dart';

import 'detail_screen.dart';
import 'theme_logic.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  bool _showUpIcon = false;

  @override
void initState() {
  super.initState();
  _scroller.addListener(() {
    if (_scroller.position.pixels < 500) {
      setState(() {
        _showUpIcon = false;
      });
    } else {
      setState(() {
        _showUpIcon = true;
      });
    }
  });
}


  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: _buildAppBar(),
      floatingActionButton: _showUpIcon ? _buildFloating(): null,
      drawer: _buildDrawer(),
      body: _buildBody(),

    );
  }
  Widget _buildSkeletonizer(){
    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    double screenWidth = MediaQuery.of(context).size.width;

    return Skeletonizer(
      child: GridView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth > 1000 ? (screenWidth - 1000) / 2 : 8,
          vertical: 8,
        ),
        // controller: _scroller,
        // physics: BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _gridStyle ? (isLandscape ? 4 : 2) : 1,
          childAspectRatio: _gridStyle ? 3 / 5 : 3 / 3,
        ),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    child: Container(
                      width: double.maxFinite,
                      height: double.maxFinite,
                      color: Colors.grey,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "asd asd asd sd asd sad asd",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  padding: const EdgeInsets.all(8.0),
                  child: Text("asdasd sa d", textAlign: TextAlign.right),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  Widget _buildLoading() {
    return Skeletonizer(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: double.maxFinite,
                height: 200,
                color: Colors.pink,
              ),
              Text("a das dsd as da ds dsa da"),
              Text("da ds dsa da"),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildDrawer() {
    return Drawer(backgroundColor: Theme.of(context).colorScheme.primary);
  }

  
  bool _gridStyle = true;

  final _searchCtrl = TextEditingController();

  AppBar _buildAppBar() {
    bool dark = context.watch<ThemeLogic>().dark;
    _gridStyle = context.watch<GridstyleLogic>().gridStyle;

    return AppBar(
      title: TextField(
        controller: _searchCtrl,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search,color: Colors.white60,),
          hintText: "Search...",
          hintStyle: TextStyle(
            color: Colors.white60,
          )
        ),
        onSubmitted: (text){
          setState(() {
            _futureData = ProductService().search(text.trim());
          });
          
        },
      ),
    );
  }

  // Future<String> _readFakeData() {
  //   return Future.delayed(Duration(seconds: 2), () {
  //     return "Some Fake Data";
  //   });
  // }

  // Future<List<Map<String, dynamic>>> _readApiData() async {
  //   try {
  //     http.Response response = await http.get(
  //       Uri.parse("https://api.escuelajs.co/api/v1/products"),
  //     );
  //     if (response.statusCode == 200) {
  //       String res = response.body;

  //       List list = jsonDecode(res);
  //       List<Map<String, dynamic>> jsonList = list
  //           .map((x) => x as Map<String, dynamic>)
  //           .toList();
  //       return jsonList;
  //     } else {
  //       throw Exception("Error status code: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     throw Exception(e.toString());
  //   }
  // }

   late Future<List<ProductModel>> _futureData = ProductService().search(_searchCtrl.text.trim());

  Widget _buildBody() {
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureData = ProductService().search(_searchCtrl.text.trim());
          });
        },
        child: FutureBuilder<List<ProductModel>>(
          future: _futureData,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(snapshot.error.toString()),
                  FilledButton(
                    onPressed: () {
                      setState(() {
                        _futureData =ProductService().search(_searchCtrl.text.trim());
                      });
                    },
                    child: Text("RETRY"),
                  ),
                ],
              );
            }

            if (snapshot.connectionState == ConnectionState.done) {
              return _buildGridView(snapshot.data);
            } else {
              return _buildSkeletonizer();
            }
          },
        ),
      ),
    );
  }
  

  Widget _buildFloating() {
  return FloatingActionButton(
    onPressed: () {
      _scroller.animateTo(
        0,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    },
    child: const Icon(Icons.arrow_upward),
  );
}

final _scroller = ScrollController();



 //bool _gridStyle = false;

  Widget _buildGridView(List<ProductModel>? items) {
    if (items == null) {
      return Center(child: Icon(Icons.list));
    }

    bool isLandscape = 
    MediaQuery.of(context).orientation == Orientation.landscape;

    double screenWidth = MediaQuery.of(context).size.width;

    // return Container(
    //   constraints:  BoxConstraints(
    //     maxWidth: 1000,
    //   ),
    
     return GridView.builder(
      padding:  EdgeInsets.symmetric(
        horizontal: screenWidth > 1000 ? (screenWidth - 1000) / 2 : 8,
        vertical: 8
      ),
      controller: _scroller,
      physics: BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        // crossAxisCount: 2,
        // childAspectRatio: 3/5,

        crossAxisCount: _gridStyle ? (isLandscape ? 4:2) : 1,
        childAspectRatio: _gridStyle ? 3 / 5 : 3 / 3,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
       final item = items[index];
       return InkWell(
       onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => DetailScreen(item)),
        );
      },
      child: Card(
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: item.images[0],
                    placeholder: (_, _) => Container(color: Colors.grey,),
                    errorWidget: (_, _, _) => Container(color: Colors.grey.shade800,),
                    width: double.maxFinite,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
  
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("${item.title}",maxLines: 1,overflow:  TextOverflow.ellipsis,),
              ),
              Container(
                width: double.maxFinite,
                padding: const EdgeInsets.all(8.0),
                child: Text("USD ${item.price}",textAlign: TextAlign.right,
                style: TextStyle(
                  color: Colors.red,fontWeight: FontWeight.bold, 
                ),
              ),
              )
            ],
          ),
        ),
       );
      },
    );
  
  }
}
