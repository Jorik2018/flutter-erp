import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'PDF/PdfGeneratonScreen.dart';
import 'Quiz/QuizQuestionScreen.dart';
import 'customWidget/ButtonIcon.dart';
import 'customWidget/customWidgetMethods.dart';

class AskOperator extends StatelessWidget {
  const AskOperator({super.key, required this.isQuiz});
  final bool isQuiz;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(60.0),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: const CustomAppBar(),
          ),
        ),
        body: SafeArea(
          child: SizedBox(
            height: double.infinity,
            child: Center(
              child: SingleChildScrollView(
                physics: const ScrollPhysics(parent: ScrollPhysics()),
                child: Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        ButtonIcon(
                          icon: FontAwesomeIcons.plus.data,
                          function: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => isQuiz
                                    ?  QuizQuestionScreen(
                                        icon: FontAwesomeIcons.plus.data,
                                      )
                                    :  PdfGenerationScreen(
                                        icon: FontAwesomeIcons.plus.data,
                                        operator: 'sum',
                                      ),
                              )),
                        ),
                        ButtonIcon(
                          icon: FontAwesomeIcons.minus.data,
                          function: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => isQuiz
                                    ?  QuizQuestionScreen(
                                        icon: FontAwesomeIcons.minus.data,
                                        operator: 'minus',
                                      )
                                    :  PdfGenerationScreen(
                                        icon: FontAwesomeIcons.minus.data,
                                        operator: 'minus',
                                      ),
                              )),
                        ),
                      ],
                    ),
                    const SizedBox(height: 60),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        ButtonIcon(
                          icon: FontAwesomeIcons.xmark.data,
                          function: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => isQuiz
                                    ?  QuizQuestionScreen(
                                        icon: FontAwesomeIcons.xmark.data,
                                        operator: 'multiplication')
                                    :  PdfGenerationScreen(
                                        icon: FontAwesomeIcons.xmark.data,
                                        operator: 'multiplication'),
                              )),
                        ),
                        ButtonIcon(
                          icon: FontAwesomeIcons.divide.data,
                          function: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => isQuiz
                                    ?  QuizQuestionScreen(
                                        icon: FontAwesomeIcons.divide.data,
                                        operator: 'division',
                                      )
                                    :  PdfGenerationScreen(
                                        icon: FontAwesomeIcons.divide.data,
                                        operator: 'division',
                                      ),
                              )),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
