import 'package:ecommerce_flutter/src/presentation/pages/auth/login/LoginBlocCubit.dart';
import 'package:ecommerce_flutter/src/presentation/widgets/DefaultTextField.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginContent extends StatelessWidget {
  LoginBlocCubit? bloc;
  LoginContent(this.bloc);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentGeometry.center,
      children: [
        Image.asset(
          'assets/img/background3.jpg',
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          fit: BoxFit.cover,
          color: Colors.black45,
          colorBlendMode: BlendMode.darken,
        ),
        Container(
          width: MediaQuery.of(context).size.width * 0.85,
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: BoxDecoration(
            color: Color.fromRGBO(255, 255, 255, 0.3),
            borderRadius: BorderRadius.all(Radius.circular(25)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.person, color: Colors.white, size: 125),
              Text(
                'LOGIN',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 25, right: 25),
                child: StreamBuilder(
                  stream: bloc?.emailStream,
                  builder: (context, snapshot) {
                    return DefaultTextField(
                      label: 'Correo electrónico',
                      icon: Icons.email,
                      errorText: snapshot.error?.toString(),
                      onChanged: (text) {
                        bloc?.changeEmail(text);
                      },
                    );
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 25, right: 25),
                child: StreamBuilder(
                  stream: bloc?.passwordStream,
                  builder: (context, snapshot) {
                    return DefaultTextField(
                      label: 'Contraseña',
                      icon: Icons.lock,
                      errorText: snapshot.error?.toString(),
                      onChanged: (text) {
                        bloc?.changePassword(text);
                      },
                      obscureText: true,
                    );
                  },
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 55,
                margin: EdgeInsets.only(
                  left: 25,
                  right: 25,
                  top: 25,
                  bottom: 15,
                ),
                child: StreamBuilder(
                  stream: bloc?.validateForm,
                  builder: (context, snapshot) {
                    return ElevatedButton(
                      onPressed: () {
                        if (snapshot.hasData) {
                          bloc?.login();
                        } else {
                          Fluttertoast.showToast(
                            msg:
                                'Por favor ingresa un correo y contraseña válidos',
                            toastLength: Toast.LENGTH_LONG,

                            ///gravity: ToastGravity.BOTTOM,
                            ///timeInSecForIosWeb: 1,
                            ///backgroundColor: Colors.red,
                            ///textColor: Colors.white,
                            ///fontSize: 16.0,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: snapshot.hasData
                            ? Colors.green
                            : Colors.grey,
                      ),
                      child: Text(
                        'INICIAR SESIÓN',
                        style: TextStyle(color: Colors.black),
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 62,
                    height: 1,
                    color: Colors.white,
                    margin: EdgeInsets.only(right: 5),
                  ),
                  Text(
                    '¿No tienes cuenta?',
                    style: TextStyle(color: Colors.white, fontSize: 17),
                  ),
                  Container(
                    width: 62,
                    height: 1,
                    color: Colors.white,
                    margin: EdgeInsets.only(left: 5),
                  ),
                ],
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                height: 55,
                margin: EdgeInsets.only(left: 25, right: 25, top: 15),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'register');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  child: Text(
                    'REGISTRATE',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
