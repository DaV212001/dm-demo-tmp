import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  CustomSearchBar({super.key});
  final TextEditingController searchBarController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
        child: Row(
          children: [
            Expanded(
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: const [
                        BoxShadow(
                            color: Colors.black54,
                            blurRadius: 2
                        )
                      ]
                  ),
                  child: TextField(
                    controller: searchBarController,
                    decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none
                        ),
                        prefixIcon: Icon(Icons.search)
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                )
            ),
            SizedBox(width:10),

            Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: AppColors.primary
                ),
                child: IconButton(onPressed: (){}, icon: Icon(Icons.search),color: Colors.white,)
            ),

          ],
        )
    )
    ;
  }
}
