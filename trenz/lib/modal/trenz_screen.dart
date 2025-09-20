import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';


import '../trenz_service.dart';
class TrenzScreen extends StatelessWidget {
  const TrenzScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double width=MediaQuery.of(context).size.width;
    return Scaffold(
      body: FutureBuilder(future: fetchTrenzData(),
          builder: (context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
         return Center(child:CircularProgressIndicator(color: Colors.black,),);
        }
        else if(snapshot.hasError){
         return Center(child: Text("Error:${snapshot.error}"),);
        }
        else if(snapshot.hasData){
          return  CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 400,
                collapsedHeight: 60,
                backgroundColor: Color(0xFF832C70).withOpacity(0.5),
                elevation: 10,
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.asset("assets/f7c5612f10e42d7c139eafa60992283d.jpg",fit: BoxFit.cover,),
                  title: Text("Trenzz....Collection",
                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 24,color: Colors.white),),
                ),
              ),
             SliverToBoxAdapter(
               child: Wrap(
                 crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.spaceEvenly,
                 children: List.generate(
                      snapshot.data!.products!.length,
                          (index){
                        var item=snapshot.data!.products![index];
                        return SizedBox(
                          width: width/2,
                          child: Card(
                            color: Colors.white,
                              elevation: 10,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      SizedBox(
                                       height: 180,
                                        width:width/2,
                                        child:CachedNetworkImage(imageUrl: item.image??"",fit: BoxFit.cover,
                                        placeholder: (context,url)=>CircularProgressIndicator(),
                                        errorWidget: (context,url,error)=>Image.asset("assets/Rectangle 15.png",fit: BoxFit.cover,) ,),


                                      ),
                                      Positioned(
                                        top:0,right: 0,
                                          child: Stack(alignment: Alignment.center,
                                            children: [
                                              SizedBox(
                                                height:60,
                                                child: Image.asset("assets/label.png"),),
                                                  Text("${item.discount}%",style: TextStyle(color: Colors.white,fontSize: 10),)

                                              ,
                                            ],
                                          )),
                                      Positioned(
                                          right: 10,bottom: 10,
                                          child: Icon(Icons.favorite_border,color: Colors.black,))
                                    ],
                                  ),
                                  Padding(
                                    padding:  EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      spacing: 5,
                                      children: [
                                        Text(item.category??"",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                                        Text(item.name??"",style: TextStyle(fontSize: 15),),
                                        Container(
                                          width: 250,
                                        height: 20,
                                        decoration: BoxDecoration(
                                        gradient: LinearGradient(colors:[Color(0xFF832C70),Color(0xFF832C70).withOpacity(0.5),Colors.white70],
                                            end: Alignment.centerLeft ,
                                        begin: Alignment.centerRight),
                                          borderRadius: BorderRadius.only(topRight: Radius.circular(5),bottomRight: Radius.circular(5))
                                      ),
                                          child:RichText(text: TextSpan(
                                            children:[
                                              TextSpan(text: "₹${item.mrp}",style: TextStyle(decoration: TextDecoration.lineThrough)),
                                              TextSpan(text: "    ₹${item.price}",style: TextStyle(fontWeight: FontWeight.bold)),

                                            ]
                                          ))
                                          // Text(item.category??"",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              )),
                        );
               
                      }),
                ),
             ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 400,
                ),
              )
            ],
          );
        }
        else{
          return Center(child: Text("No Data Found"),);
        }
          }),
    );
  }
}
