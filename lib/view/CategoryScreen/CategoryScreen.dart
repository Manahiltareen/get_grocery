import 'package:flutter/material.dart';
import 'package:get_grocery/controller/ApiController.dart';
import 'package:get_grocery/view/ProductDetail/ProductDetail.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  TextEditingController searchcontroller = TextEditingController();
  List<Map<String, dynamic>>  filteredfood = [];
  List<String> recentsearch = [];

  final Getgrocery getGrocery = Getgrocery();
  @override
  void initState() {
    super.initState();
    fetchfruits();
  }

  void fetchfruits() async {
    await getGrocery.fetchdada();
    setState(() {
        filteredfood = getGrocery.grocery;
    });
  }
  @override
  Widget build(BuildContext context) {
    List<double> prices = [
      4.99, 7.49, 5.99, 6.99, 3.50, 8.25, 9.75, 2.99, 5.25, 6.30,
      4.20, 7.90, 6.40, 3.75, 8.10, 4.60, 9.20, 5.80, 7.60, 3.95
    ];
    final categories = filteredfood;


    void searchfood (String query) {
      if(query.isEmpty){

        setState(() {
          filteredfood = getGrocery.grocery;
        });
      }
      else{
        final suggestions = categories.where((item) {
          final title = item["strCategory"].toString().toLowerCase();
          return title.contains(query.toLowerCase());
        }).toList();
        setState(() {
          filteredfood = suggestions;
        });
      }
      if(!recentsearch.contains(query)){
        recentsearch.insert(0, query);
      }
      if(recentsearch.length > 5){
        recentsearch.sublist(0,5);
      }

    }
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Grocery plus", style: TextStyle(color: Colors.black)),
        elevation: 0,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications, color: Colors.black)),
        ],
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: TextFormField(
                onChanged: searchfood,
                controller: searchcontroller,
                decoration: InputDecoration(
                  hintText: "Search",
                  filled: true,
                  fillColor: Colors.white70,
                  constraints: BoxConstraints(maxWidth: 400),
                  prefixIcon: Icon(Icons.search),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                ),
              ),
            ),

          ),
          filteredfood.isEmpty ? SliverToBoxAdapter(
            child: Center(child: Text(" Data not found ")),
          ):
          SliverPadding(
            padding:  const EdgeInsets.fromLTRB(16, 16, 16, 70),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  return InkWell(
                    onTap: (){
                      final item = filteredfood[index];
                      final price = prices[index];
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetail(
                            title: item["strCategory"],
                            description: item["strCategoryDescription"],
                            imageUrl: item["strCategoryThumb"],
                            price: price,
                          ),
                        ),
                      );
                    },
                    child: Card(

                      color: Colors.white,
                      elevation: 8,
                      child: Column(
                        children: [
                          Image.network(
                              categories[index]["strCategoryThumb"]),
                          Text(categories[index]["strCategory"])
                        ],
                      )
                    ),
                  );
                },
                childCount: categories.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.3 / 1, // or even 1 / 1.5

              ),
            ),
          ),
        ],
      ),
    );

    }
}
