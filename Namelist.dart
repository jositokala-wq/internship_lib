import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NameList extends StatefulWidget {
  const NameList({super.key});

  @override
  State<NameList> createState() => _NameListState();
}

class _NameListState extends State<NameList> {
  String _name = 'JOSIRAM';
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment:MainAxisAlignment.center,
        crossAxisAlignment:CrossAxisAlignment.center,
        children: [
          NameTextWidget(name:_name, textSize:26,),
          ElevatedButton(onPressed: () {
            setState(() {
              _name = 'Bharath';
              _name = _name +' '+'giridhar';
            });
          },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,

            ), child: Text('Click'),)
        ],
      ),
    );
  }
}

class NameTextWidget extends StatelessWidget{
const NameTextWidget({super.key,
required this.name,
required this.textSize,});

final String name;
final double textSize;

@override
  Widget build(BuildContext context){
  return Text(name, style: TextStyle(fontSize: textSize, fontStyle: FontStyle.italic
  ));
}
}