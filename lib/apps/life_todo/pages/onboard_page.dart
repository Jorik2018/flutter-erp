import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import 'todo_list_page/todo_list_page.dart';
import '../misc/user_image.dart';
import '../misc/tasks_list.dart';
import '../user.dart';
import 'dart:io';
import '../misc/mycolors.dart';
import '../misc/io_manager.dart';

bool card1 = false;
bool card2 = false;

class OnboardPage extends StatefulWidget {
  @override
  _OnboardPageState createState() => _OnboardPageState();
}

class _OnboardPageState extends State<OnboardPage> {
  late AssetImage bgImage;
  XFile? profileImageFile;
  PageController pageController = PageController();
  TextEditingController controller = TextEditingController();
  LinearGradient transparentToWhite = LinearGradient(
    colors: [Colors.red, Colors.transparent],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  @override
  void initState() {
    super.initState();
    bgImage = AssetImage('res/forest.jpg');
    bgImage.resolve(ImageConfiguration.empty);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView(
        physics: NeverScrollableScrollPhysics(),
        controller: pageController,
        children: <Widget>[
          onboardPage(Icons.show_chart, 'Keep track of your life.', '1/3'),
          onboardPage(Icons.map, 'Discover adventures to live.', '2/3'),
          onboardPage(Icons.people, 'Share with your friends (soon).', '3/3'),
          nameAndImagePage(),
          tutorialPage(),
        ],
      ),
    );
  }

  Widget onboardPage(IconData icon, String text, String pageNum) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Flexible(
          flex: 1,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0acffe), Color(0xFF495aff)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(child: Icon(icon, color: Colors.white, size: 120.0)),
          ),
        ),
        Flexible(
          flex: 1,
          child: Container(
            margin: EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 34.0,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(pageNum),
                    IconButton(
                      onPressed: () => pageController.nextPage(
                        duration: Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      ),
                      icon: Icon(Icons.arrow_forward, color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget nameAndImagePage() {
    return Stack(
      children: <Widget>[
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: bgImage, fit: BoxFit.cover),
          ),
        ),
        ListView(
          children: <Widget>[
            /// Logo
            Align(
              alignment: FractionalOffset.topCenter,
              child: Container(
                margin: EdgeInsets.only(left: 32.0, top: 48.0, right: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Life Todo.',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 48.0,
                        color: Colors.white,
                      ),
                    ),
                    Padding(padding: EdgeInsets.only(bottom: 4.0)),
                    Text(
                      'Your life checklist ✅',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),

            /// Image and name card
            Padding(padding: EdgeInsets.only(bottom: 32.0)),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 32.0),
              child: Material(
                elevation: 8.0,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SizedBox.fromSize(
                      size: Size.fromHeight(200.0),
                      child: Material(
                        child: Stack(
                          children: <Widget>[
                            Center(child: UserImage()),
                            Align(
                              alignment: Alignment.topRight,
                              child: Container(
                                child: IconButton(
                                  onPressed: () => getImage(),
                                  icon: Icon(Icons.add_a_photo),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 24.0,
                      ),
                      child: TextField(
                        controller: controller,
                        decoration: InputDecoration.collapsed(
                          hintText: 'What\'s your name?',
                        ),
                        onChanged: (_) => setState(() {}),
                        style: TextStyle(fontSize: 18.0, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// Continue button
            Align(
              alignment: Alignment.center,
              child: Container(
                margin: EdgeInsets.only(top: 48.0),
                child: Material(
                  elevation:
                      controller.text.length >= 4 &&
                          controller.text.length <= 10
                      ? 4.0
                      : 0.0,
                  child: Container(
                    decoration:
                        controller.text.length >= 4 &&
                            controller.text.length <= 10
                        ? BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF0acffe), Color(0xFF495aff)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          )
                        : BoxDecoration(color: Colors.grey),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () =>
                            controller.text.length >= 4 &&
                                controller.text.length <= 10
                            ? saveName(controller.text)
                            : null,
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 90.0,
                            vertical: 16.0,
                          ),
                          child: Text(
                            'CONTINUE',
                            style: TextStyle(
                              fontSize: 24.0,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ].reversed.toList(),
          shrinkWrap: true,
          reverse: true,
        ),
      ],
    );
  }

  Widget tutorialPage() {
    return Container(
      margin: EdgeInsets.only(top: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            margin: EdgeInsets.only(left: 24.0, right: 2.0, top: 16.0),
            child: Text(
              'Hey ${User.name},',
              style: TextStyle(
                fontSize: 42.0,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 24.0, right: 24.0, bottom: 16.0),
            child: Text(
              'nice to meet you!',
              style: TextStyle(
                fontSize: 28.0,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 24.0, right: 24.0, bottom: 48.0),
            child: Text(
              'To complete tasks, click the checkbox, or click anywhere on the card. It should become blue.',
              style: TextStyle(fontSize: 18.0),
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 16.0, right: 16.0, bottom: 12.0),
            child: Material(
              elevation: 2.0,
              color: card1 ? MyColors.blue : Colors.white,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    setState(() => card1 = !card1);

                    if (card1)
                      User.completedTasks.add(TasksList.tasks[0]);
                    else
                      User.removeTask(TasksList.tasks[0].description);

                    IOManager.saveCompletedTasks();
                  },
                  child: Container(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        /// Emoji text
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            /// Task emoji
                            Flexible(
                              child: Text(
                                TasksList.tasks[0].emoji,
                                style: TextStyle(fontSize: 28.0),
                              ),
                            ),
                          ],
                        ),
                        Padding(padding: EdgeInsets.only(bottom: 16.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            /// Task description
                            Flexible(
                              child: Text(
                                TasksList.tasks[0].description.endsWith('.')
                                    ? TasksList.tasks[0].description
                                    : TasksList.tasks[0].description + '.',
                                style: TextStyle(
                                  color: card1 ? Colors.white : Colors.black,
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Checkbox(
                              onChanged: (bool? newState) {
                                setState(() => card1 = newState!);

                                if (newState!)
                                  User.completedTasks.add(TasksList.tasks[0]);
                                else
                                  User.removeTask(
                                    TasksList.tasks[0].description,
                                  );

                                IOManager.saveCompletedTasks();
                              },
                              activeColor: MyColors.blue,
                              value: card1,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 16.0, right: 16.0, bottom: 12.0),
            child: Material(
              elevation: 2.0,
              color: card2 ? MyColors.blue : Colors.white,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    setState(() => card2 = !card2);

                    if (card2)
                      User.completedTasks.add(TasksList.tasks[1]);
                    else
                      User.removeTask(TasksList.tasks[1].description);

                    IOManager.saveCompletedTasks();
                  },
                  child: Container(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        /// Emoji text
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            /// Task emoji
                            Flexible(
                              child: Text(
                                TasksList.tasks[1].emoji,
                                style: TextStyle(fontSize: 28.0),
                              ),
                            ),
                          ],
                        ),
                        Padding(padding: EdgeInsets.only(bottom: 16.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            /// Task description
                            Flexible(
                              child: Text(
                                TasksList.tasks[1].description.endsWith('.')
                                    ? TasksList.tasks[1].description
                                    : TasksList.tasks[1].description + '.',
                                style: TextStyle(
                                  color: card2 ? Colors.white : Colors.black,
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Checkbox(
                              onChanged: (bool? newState) {
                                setState(() => card2 = newState!);

                                if (newState!)
                                  User.completedTasks.add(TasksList.tasks[1]);
                                else
                                  User.removeTask(
                                    TasksList.tasks[1].description,
                                  );

                                IOManager.saveCompletedTasks();
                              },
                              activeColor: MyColors.blue,
                              value: card2,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          card1 && card2
              ? Container(
                  margin: EdgeInsets.only(left: 16.0, right: 16.0, top: 24.0),

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: EdgeInsets.zero,
                    ),
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => TodoListPage()),
                    ),
                    child: const ListTile(
                      title: Text(
                        "Let's start",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: Icon(Icons.arrow_forward, color: Colors.white),
                    ),
                  ),
                )
              : Container(),
        ],
      ),
    );
  }

  Future<void> getImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (image == null || !mounted) return;

    setState(() {
      profileImageFile = image;
      User.userImagePath = image.path;
    });

    await User.prefs!.setString('userImage', image.path);
  }

  saveName(String userName) async {
    if (userName.trim().length > 10 || userName.trim().length < 4) {
      return;
    }

    User.prefs!.setString('userName', userName.trim());
    await User.prefs!.commit();

    setState(() => User.name = userName.trim());

    if (User.userImagePath != null)
      pageController.nextPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    else
      showAskImageDialog();
  }

  void showAskImageDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("You didn't add a profile image"),
        content: const Text('You are still able to add one afterwards.'),
        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.blue),
            onPressed: () {
              Navigator.pop(dialogContext);
              getImage();
            },
            child: const Text('ADD AN IMAGE'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.black54),
            onPressed: () {
              Navigator.pop(dialogContext);
              pageController.nextPage(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              );
            },
            child: const Text('CONTINUE'),
          ),
        ],
      ),
    );
  }
}
