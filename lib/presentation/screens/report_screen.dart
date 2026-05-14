// //a report Screen ,have option to select issue ,issue shown as in a row , issue text and left to it a circle bubble ,when user click on the bubble it will be filled with color and the issue will be selected


import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/theme/colors.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/presentation/core/widgets/custom_button.dart';
import 'package:flutter_svg/svg.dart';
// class ReportScreen extends StatelessWidget {
//   const ReportScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Report Ad')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [

//               RichText(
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
//                           text: '567878',
//                           style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
//                         ),
//                      ],
//                     ),),
//             const SizedBox(height: 20,),
//             Divider(),
//             const Text('Select an issue ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),),
//             const SizedBox(height: 40,),
//             ...['Inappropriate Content', 'Scam or Fraud', 'Duplicate Ad', 'Other'].map((issue) {
//               return Row(
//                 children: [

//                    //   Added CarouselSliderController in circle -which  manages carousel navigation Dots are now clickable - tap any dot to jump to that image

//                    //when touch circle,fill it with blue Color

//                   GestureDetector(
//                     onTap: () {


                      
//                     },
//                     child: Container(
//                       width: 24,
//                       height: 24,
//                       margin: const EdgeInsets.only(right: 12),
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         border: Border.all(color: const Color.fromARGB(255, 12, 9, 215)),
//                       ),
//                       child: const Center(
//                         child: Icon(Icons.check, size: 16, color: Colors.transparent), // Change to visible when selected
//                       ),
//                     ),
//                   ),
                  
//                   Text(issue, style: const TextStyle(fontSize: 14),),

//                 ],
//               );
//             }
//             )]),
//       ),
//     );
//             }}

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final List<String> reports = [
    "Spam Report",
    "False Report",
    "offensiveReport",
    "wrong Report",
  ];

  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      
    
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(

            
            children: [



              Row(
                children: [
                  GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: SvgPicture.asset(AppAssets.arrowLeft),
                        ),SizedBox(width: 10,),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Report Ad',
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                ],
              ),
                     RichText(
                        text:
                       TextSpan(children:  [
                          const TextSpan(
                            text: 'Ad ref :',
                            style: TextStyle(color: Colors.blueGrey,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        
                          TextSpan(
                            text: '567878',
                            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                          ),
                       ],
                      ),),
              const SizedBox(height: 20,),
              Divider(),
              Align
              (alignment: Alignment.centerLeft,
                child: const Text('Select an issue ', style: TextStyle(
                  color: ColorResources.hintGrey,
                  fontSize: 16, fontWeight: FontWeight.w400),)),
              const SizedBox(height: 10,),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: reports.length,
                           //   separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final isSelected = selectedIndex == index;
              
                  return InkWell(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        children: [
                          /// Selection Circle
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color:isSelected ? Colors.blue : Colors.grey,
                                width: 2,
                              ),
                              color: isSelected
                                  ?  ColorResources.primaryColor
                                  : ColorResources.white,
                            ),
                          ),
              
                          const SizedBox(width: 14),
              
                          /// Report Name
                          Text(
                            reports[index],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
        
              const SizedBox(height: 24),
        
              /// Bottom Container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: ColorResources.hintGrey,
                  borderRadius: BorderRadius.circular(16),
              
                ),
                child: TextField(
          decoration: InputDecoration(fillColor: const Color.fromARGB(255, 222, 201, 201),
          //wan tto change hinttext position to top left and add padding to it
            hintText: 'Enter Season',
            hintStyle: const TextStyle(
              color: Color.fromARGB(255, 154, 123, 123),
              fontSize: 14,
            ),
             border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
             enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
             focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),

            contentPadding: const EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 16,
            ),
          ),
        )
              ),
            ],
          ),
        ),
      ),
    );
  }
}