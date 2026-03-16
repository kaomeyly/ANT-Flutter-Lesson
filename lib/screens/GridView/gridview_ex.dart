import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/product_dataset.dart';

class GridviewEx extends StatelessWidget {
  const GridviewEx({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("GridView Example"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Container(
                color: Colors.brown,
                height: 150,
              ),
              Container(
                color: Colors.grey,
                height: 150,
              ),
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: productData.length,
                // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                //   crossAxisCount: 2,//fixed grid
                //   crossAxisSpacing: 20,
                //   mainAxisSpacing: 10,
                //   // childAspectRatio: 2,
                //   mainAxisExtent:
                //       200, //use for control width and height cannot control width auto
                // ),
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 250, //dynamic grid with
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    color: Colors.pink[200],
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Image.network(
                            productData[index]["thumbnail"],
                            fit: BoxFit.cover,
                          ),
                        ),
                        Text("${productData[index]["title"]}"),
                        Text("Price : ${productData[index]["price"]} \$"),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
