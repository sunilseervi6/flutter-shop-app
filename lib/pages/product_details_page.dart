

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_app/providers/cart_provider.dart';

class ProductDeatilsPage extends StatefulWidget {
  final Map<String, Object> product;
  const ProductDeatilsPage({super.key, required this.product});

  @override
  State<ProductDeatilsPage> createState() => _ProductDeatilsPageState();
}

class _ProductDeatilsPageState extends State<ProductDeatilsPage> {
  int selectedSize = 0;

  void onTap() {
    if(selectedSize != 0){
      Provider.of<CartProvider>(context, listen: false).addToCart(
      {
        'id': widget.product['id'] ,
        'title': widget.product['title'] ,
        'price': widget.product['price'] ,
        'imageUrl': widget.product['imageUrl'], 
        'company': widget.product['company'] ,
        'size':selectedSize,
      },
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Product added to cart successfully!'),
      ),
    );

    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a size before adding to cart.'),
        ),
      );
    }
    // Implement add to cart functionality
    
  
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text('Product Details'),
      ),
      body: Column(
        children: [
          Text(widget.product['title'] as String,
            style: Theme.of(context).textTheme.titleLarge
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Image.asset(widget.product['imageUrl'] as String,
              height: 250,
            ),
          ),
          const Spacer(flex: 2),
          Container(
            height: 250,
            decoration: BoxDecoration(
              color:const Color.fromRGBO(247, 247, 249, 1),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children:[
                Text(
                  '\$${widget.product['price']}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),

                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: (widget.product['sizes']as List<int>).length,
                    
                    itemBuilder: (context, index){
                    final size = (widget.product['sizes'] as List<int>)[index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                        onTap: (){
                          setState(() {
                            selectedSize = size;
                          });
                        },
                        child: Chip(
                          backgroundColor: selectedSize == size
                            ? Theme.of(context).colorScheme.primary
                            : Colors.white,
                          label: Text(size.toString()),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton.icon(
                    onPressed: onTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      fixedSize: const Size(350, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    icon: const Icon(
                      Icons.shopping_cart,
                      color: Colors.black,
                    ),
                    label: const Text(
                      'Add to Cart',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            )
          )

        ],
      ),

    );
  }
}