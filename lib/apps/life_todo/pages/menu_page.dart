import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import '../user.dart';
import 'onboard_page.dart';
import '../misc/user_image.dart';
import '../misc/io_manager.dart';
import '../misc/tasks_list.dart';
import 'package:share_plus/share_plus.dart';

class MenuPage extends StatefulWidget {
  State todoListPageState;
  MenuPage(this.todoListPageState);

  @override
  _MenuPageState createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        // Upper part
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            /// Profile infos
            SizedBox.fromSize(
              size: Size.fromHeight(250.0),
              child: Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  /// Upper gradient
                  SizedBox.expand(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF0acffe), Color(0xFF495aff)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),

                  /// Black transparent overlay
                  SizedBox.expand(child: Container(color: Colors.black38)),

                  /// Name, tasks num and share button
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Container(
                      margin: EdgeInsets.all(24.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                margin: EdgeInsets.only(bottom: 24.0),
                                child: Material(
                                  elevation: 4.0,
                                  shape: CircleBorder(),
                                  child: CircleAvatar(
                                    radius: 42.0,
                                    child: InkWell(
                                      onTap: () => changeUserImage(),
                                      onLongPress: () => removeUserImage(),
                                      child: UserImage(),
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                User.name!,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 40.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                User.completedTasks.length.toString() +
                                    ' completed tasks out of ' +
                                    TasksList.tasks.length.toString(),
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                          Material(
                            shape: CircleBorder(),
                            color: Colors.transparent,
                            child: IconButton(
                              onPressed: () => SharePlus.instance.share(
                                ShareParams(
                                  text:
                                      '${User.name!} has completed '
                                      '${User.completedTasks!.length} tasks in Life Todo! '
                                      'Can you beat him?\n\n'
                                      'Download it here: '
                                      'https://play.google.com/store/apps/details?id=com.skuu.lifetodo',
                                ),
                              ),
                              icon: Icon(Icons.share, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Menu buttons
            Padding(padding: EdgeInsets.only(top: 16.0)),
            const ListTile(
              enabled: false,
              leading: Icon(Icons.people, color: Colors.grey),
              title: Text(
                'My friends (soon)',
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                  fontSize: 20.0,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text(
                'About',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 20.0,
                ),
              ),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationLegalese:
                      'Check the privacy policy at:\n\n'
                      'https://gist.githubusercontent.com/Ivaskuu/'
                      '9f1891f62189289e7d9a7c31e297a98a/raw/'
                      'fb813af5940de6fe30efcd8e0a63bca1d4ee7a55/'
                      'Life%2520todo%2520privacy%2520policy',
                  applicationVersion: 'Beta: v0.2',
                  applicationIcon: Image.asset('res/icon.png', width: 80.0),
                );
              },
            ),
          ],
        ),
        // Logout button
        Container(
          margin: EdgeInsets.only(bottom: 32.0, left: 32.0, right: 32.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink,
              padding: EdgeInsets.zero,
            ),
            onPressed: () async {
              await User.prefs!.remove('userName');
              await User.prefs!.remove('userImage');
              await User.prefs!.remove('rateDialog');

              IOManager.saveCompletedTasks();
              User.userImagePath = null;
              User.completedTasks = [];

              if (!context.mounted) return;

              Navigator.of(context).pop();
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => OnboardPage()),
              );
            },
            child: const ListTile(
              title: Text('LOGOUT', style: TextStyle(color: Colors.white)),
              trailing: Icon(Icons.exit_to_app, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  changeUserImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      await User.prefs!.setString('userImage', image.path);
      User.userImagePath = image!.path;
    }
    setState(() {});
    widget.todoListPageState.setState(() {});
  }

  removeUserImage() async {
    await User.prefs!.remove('userImage');
    User.prefs!.commit();

    User.userImagePath = null;
    setState(() {});
    widget.todoListPageState.setState(() {});
  }
}
