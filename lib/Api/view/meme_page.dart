import 'package:counterapp/Api/provider/meme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MemePage extends StatefulWidget {
  const MemePage({super.key});

  @override
  State<MemePage> createState() => _MemePageState();
}

class _MemePageState extends State<MemePage> {

  @override
  void initState() {
    super.initState();
    Future.microtask((){
      context.read<MemeProvider>().loadmemes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Memes'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 15
        ),
      ),
      body: Consumer<MemeProvider>(
        builder: (context,providerobj,child) {
          if(providerobj.isLoading){
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if(providerobj.memes.isEmpty){
            return Center(
              child: Text('No memes found',style: TextStyle(
                  color: Colors.black,
                  fontSize: 25
              )),
            );
          }
          return ListView.builder(
              itemCount: providerobj.memes.length,
              itemBuilder: (context,index){
                final meme = providerobj.memes[index];
                return Card(
                  elevation: 4,
                  color: Colors.redAccent,
                  margin: EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Image.network(meme.url ?? '' ,
                      height: 400,
                      width: double.infinity,),
                      SizedBox(height: 4,),
                      Text(meme.title.toString(),style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold
                      ),)
                    ],
                  ),
                );
              });
        },
      ),
    );
  }
}

