import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class InfiniteScroll extends StatefulWidget {
  const InfiniteScroll({super.key});

  @override
  State<InfiniteScroll> createState() => _InfiniteScrollState();
}

class _InfiniteScrollState extends State<InfiniteScroll> {
List<int> imagesIds = [101,102,103,104,105,106,107,108,109,110];
bool isloading=false;
final ScrollController scrollController =ScrollController();

@override
  void initState() {
    super.initState();
    scrollController.addListener((){
        if (scrollController.position.pixels + 500>=
        scrollController.position.maxScrollExtent){
      loadNextPage();
    }
    });
  }

 @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  Future<void> onRefresh () async {
    isloading=true;
    setState(() {});

    await Future.delayed(const Duration(seconds: 3));

    isloading=false;
    final lastId = imagesIds.last;
    
    imagesIds.clear();
    imagesIds.add(lastId+1);
    addTenImages();
    setState(() {});
  }

  Future loadNextPage() async{
    if (isloading) return;
    isloading=true;
    setState(() {});
    await Future.delayed(const Duration(seconds: 2));
    addTenImages();
    isloading=false;
    setState(() {});
  }

void addTenImages(){
  final lastId = imagesIds.last;
  imagesIds.addAll([1,2,3,4,5,6,7,8,9,10].map((e) => lastId + e));
}
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: RefreshIndicator(
          onRefresh: onRefresh,
          child: ListView.builder(
            controller: scrollController,
             itemCount: imagesIds.length,
             itemBuilder: (context, index) {
                return FadeInImage(
                   placeholder: 
                       NetworkImage('https://picsum.photos/id/2/500/300'),
                   fit: BoxFit.cover,
                   width: double.infinity,
                   height: 300,
                   image: NetworkImage(
                       'https://picsum.photos/id/${imagesIds[index]}/500/300'));
              }),
        ),
      ),
    floatingActionButton: FloatingActionButton(
      onPressed: ()=> Navigator.of(context).pop(),
      //child: const Icon(Icons.arrow_back_ios_new_outlined),),
      child: isloading ? 
        SpinPerfect(
          infinite: true,
          child: const Icon(Icons.refresh_rounded)
          )
        :const Icon(Icons.arrow_back_ios_new_outlined),
      ),
    );
  }
}