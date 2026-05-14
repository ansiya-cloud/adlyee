
// class AddDetailsView extends StatefulWidget {
//   final ListingModel? listing;

//   const AddDetailsView({
//     super.key,
//     this.listing,
//   });

//   @override
//   State<AddDetailsView> createState() => _AddDetailsViewState();
// }


// class _AddDetailsViewState extends State<AddDetailsView> {
//   int _currentCarouselIndex = 0;
//   final CarouselSliderController _carouselController = CarouselSliderController();

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   void dispose() {
//     super.dispose();
//   }

//   void _submitForm() {
//     context.read<AddDetailsBloc>().add(const AddDetailsSubmitted());
//   }



//   @override
//   Widget build(BuildContext context) {

//     return BlocProvider(
//       create: (context) => AddDetailsBloc()..add(const AddDetailsInitialized()),
//       child: BlocListener<AddDetailsBloc, AddDetailsState>(
//         listener: (context, state) {
//           // if (state is AddDetailsSuccess) {
//           //   ScaffoldMessenger.of(context).showSnackBar(
//           //     const SnackBar(content: Text('Details added successfully')),
//           //   );
//           //   Navigator.pop(context);
//           // } else if (state is AddDetailsError) {
//           //   ScaffoldMessenger.of(context).showSnackBar(
//           //     SnackBar(content: Text('Error: ${state.message}')),
//           //   );
//           // }
//         },
//         child: Scaffold(
          
//           body: BlocBuilder<AddDetailsBloc, AddDetailsState>(
//             builder: (context, state) {
//               if (state is AddDetailsLoading) {
//                 return const Center(child: CircularProgressIndicator());
//               }

//               return SafeArea(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//                   child: Column(
//                     children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     GestureDetector(
//                       onTap: () => Navigator.pop(context),
//                       child: SvgPicture.asset(AppAssets.arrowLeft),
//                     ),
//                     const Spacer(),
//                     GestureDetector(
//                       onTap: () {
//                         // TODO: Handle favorite
//                       },
//                       child: SvgPicture.asset(AppAssets.favourites),
//                     ),
//                     const SizedBox(width: 16),
//                     GestureDetector(
//                       onTap: () {
//                         // TODO: Handle share
//                       },
//                       child: SvgPicture.asset(AppAssets.share),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     RichText(
//                       text:
//                      TextSpan(children:  [
//                         const TextSpan(
//                           text: 'Ad ref :',
//                           style: TextStyle(color: Colors.blueGrey,
//                             fontSize: 16,
//                             fontWeight: FontWeight.w300,
//                           ),
//                         ),
                      
//                         TextSpan(
//                           text: '5678712128',
//                           style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
//                         ),
//                      ],
//                     ),),const Spacer(),
//                     //only need to show tag new or urgent if the listing have that tag otherwise show nothing
// //change 8888



//                        SmallButton(
//                         text: widget.listing?.tag == ListingTag.newTag ? 'New' : widget.listing?.tag == ListingTag.urgent ? 'Urgent' : '',
//                          listing: widget.listing,
//                        onPressed: () {  },
                        
//                      ),
                   
//                   ],
//                 ),

//                 // Text(widget.listing?.id.toString() ?? 'N/A', style: TextStyle(fontSize: 14, color: Colors.grey.shade600),),
//                  Divider(height: 32, color: Colors.grey.shade300),

//                  Row(
//                    children: [
//                      Text(widget.listing?.title ?? 'N/A', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500,
//                      fontFamily: Dimensions.fontFamily,
//                      color: Colors.grey.shade800),),

//                      const SizedBox(width: 8),
//                        SmallButton(
//                         text: widget.listing?.tag == ListingTag.newTag ? 'New' : widget.listing?.tag == ListingTag.urgent ? 'Urgent' : '',
//                          listing: widget.listing,
//                        onPressed: () {  },
                        
//                      ),

//                       const SizedBox(width: 8),
//                       Icon(Icons.remove_red_eye_outlined, size:22, color: Colors.grey,),
//                       Text( widget.listing?.views.toString() ?? '0', style: TextStyle(fontSize: 18, color: Colors.grey.shade600),),

//                     //  SmallButton(text: widget.listing?.status == ListingStatus.viewed ? 'Viewed' : widget.listing?.status == ListingStatus.unread ? 'Unread' : 'N/A', onPressed: (){}),
//                   //SvgPicture.asset( AppAssets.views, width: 16, height: 16, color: Colors.grey.shade600,),
                 
//                    ],
//                  ),


//                  const SizedBox(height: 10,),
// //

//           //row with calendar icon and date

//                  RichText(text: TextSpan(children: 
//                  [
//                   const TextSpan(text: 'Posted : ', ),
//                   TextSpan(text: widget.listing?.date ?? 'N/A', style: const TextStyle(fontSize: 14, color: Color.fromARGB(255, 62, 52, 52)),),
                 
//                  ]
                   
//                  )),
//                  const SizedBox(height: 12,),
//                   const Text('Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industrys standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. scrambled it to make a type when an unknown printer took a galley of type and scrambled it to make a type specimen book. scrambled it to make a type', style: TextStyle(fontSize: 14, 
                 
//                   fontFamily: Dimensions.fontFamily,
//                   color: Colors.grey),),
// const SizedBox(height: 15,),

// //Carousel with dots indicator
// CarouselSlider(
//   carouselController: _carouselController,
//   items: [
//     ClipRRect(child: Image.asset(AppAssets.frame1,  fit: BoxFit.cover,)),
//     ClipRRect(child: Image.asset(AppAssets.frame1, fit: BoxFit.cover,)),
//     ClipRRect(child: Image.asset(AppAssets.frame1, fit: BoxFit.cover,)),
//   ],
//   options: CarouselOptions(
//     height: 200,
//     enableInfiniteScroll: false,
//     viewportFraction: 1.0,
//     enlargeCenterPage: false,
//     autoPlay: false,
//     onPageChanged: (index, reason) {
//       setState(() {
//         _currentCarouselIndex = index;
//       });
//     },
//   ),
// ),
// const SizedBox(height: 12),
// // Dots indicator - clickable
// Row(
//   mainAxisAlignment: MainAxisAlignment.center,
//   children: [
//     for (int i = 0; i < 3; i++)
//       GestureDetector(
//         onTap: () {
          
//         },
//         child: Container(
//           width: _currentCarouselIndex == i ? 7 : 6,
//           height: 8,
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: _currentCarouselIndex == i
//                 ? const Color(0xFF1565C0)
//                 : Colors.grey.shade300,
//           ),
//         ),
//       ),
//   ],
// ),
// const SizedBox(height: 20,),
// Row(
//   mainAxisAlignment: MainAxisAlignment.center,
//   children: [
//     Icon(Icons.location_on_outlined, size: 16, color: Colors.grey.shade600,),
//     const Text('pincode, palazhi , calicut'),
//     const SizedBox(width: 8,),
//   SvgPicture.asset(AppAssets.googlemap),
    
    
//   ],
// ),
// Divider(height: 32, color: Colors.grey.shade300),
// RichText(text: TextSpan(children: [
//   TextSpan(text: 'My Registered Number :', style: TextStyle(fontSize: 14, color: Colors.grey.shade600),),
//   TextSpan(text: ' +91 8606449640', style: TextStyle(fontSize: 14, color: Colors.grey.shade800),),
// ])),

// const SizedBox(height: 10,),
// Divider(height: 32, color: Colors.grey.shade300),
//     const SizedBox(height: 10,),

// Row(
//   children: [
//     RichText(text: TextSpan(children: [
//       TextSpan(text: 'Expiring in: :', style: TextStyle(fontSize: 14, color: Colors.grey.shade600),),
//       TextSpan(text: ' 10 days', style: TextStyle(fontSize: 14, color: Colors.grey.shade800),),
//     ])),

//     const SizedBox(width: 10,),
//     TextButton(onPressed: () => Navigator.pushNamed(context, '/report'), 
//     child: Text('Report Ad', style: TextStyle(fontSize: 14,
//      color: Color.fromARGB(255, 2, 150, 241)),))
//   ],
// ),

// //const SizedBox(height: 10,),
// Divider(height: 32, color: Colors.grey.shade300),

//    const Text('Your number will be shared with the Ad poster if you are interested.',
//    style: TextStyle(fontSize: 14, color: Color(0xFF01091B),
//    fontStyle: FontStyle.italic),),
//    const SizedBox(height: 10,),
//    CustomButton(label: 'I am interested', onPressed: () => Navigator.pushNamed(context, '/report')),
//    const SizedBox(height: 10,),
//    SvgPicture.asset(AppAssets.bannerAd,  ),

//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }

//   }

