import 'package:flutter/material.dart';

void main(){
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyApp(),
    )
    );
}
String degree="";
bool V=false;
bool V1=false;
bool V2=false;
bool V3=false;

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(100),
                bottomRight: Radius.circular(100),
              ),
              image: DecorationImage(image: NetworkImage("https://media.istockphoto.com/id/2155637046/photo/feedback-360-cycle-feedback.jpg?s=612x612&w=0&k=20&c=Ml5vjvSu74eodDGSslzD4U41fQnoFpAcw99Jd-LkH9s="),
              fit: BoxFit.cover,
              ),

            ),
          ),
          Text("FeedBack Form",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),),
          Container(
            height: 400,
            
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  TextField(

              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                hintText: "Enter the name",
                labelText: "Your Name",
                border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              )),
                        
                        ),
                SizedBox(height: 30,),
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.message),
                    hintText: "Here",
                    labelText: "ENter teh message",
                    
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    )),
                ),
                SizedBox(height: 30,),
                Text("Your Degree",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
                ),
                Row(
                  children: [
                    Radio(
                      value: "UG",
                      groupValue: degree,
                      onChanged:(value) {
                        setState(() {
                          degree=value.toString();
                          print(degree);
                        });
                      },
                      ),
                      Text("UG Student"),
                      Radio(
                      value: "PG",
                      groupValue: degree,
                      onChanged:(value) {
                        setState(() {
                          degree=value.toString();
                          print(degree);
                        });
                      },
                      ),
                      Text("PG Student"),
                      Radio(
                      value: "12 th",
                      groupValue: degree,
                      onChanged:(value) {
                        setState(() {
                          degree=value.toString();
                          print(degree);
                        });
                      },
                      ),
                      Text("12 Th"),
                  ],
                ),

                Text("Choose your Fav",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
                ),


                Row(
                  children: [
                    Checkbox(value: V, onChanged:(value){
                        setState(() {
                          V=value ?? false;
                          print(V.toString());

                        });
                    }),
                    Text("FLutter"),
                    Checkbox(value: V1, onChanged:(value){
                        setState(() {
                          V1=value ?? false;
                          print(V1.toString());

                        });
                    }),
                    Text("React"),
                    Checkbox(value: V2, onChanged:(value){
                        setState(() {
                          V2=value ?? false;
                          print(V2.toString());

                        });
                    }),
                    Text("Python"),
                    Checkbox(value: V3, onChanged:(value){
                        setState(() {
                          V3=value ?? false;
                          print(V3.toString());

                        });
                    }),
                    Text("Java"),
                  ],
                ),



                ],
              ),
            ),
          )
        ],
      ),
        
    );
  }
}
