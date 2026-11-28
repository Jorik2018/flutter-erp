import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../misc/io_manager.dart';
import '../../misc/mycolors.dart';
import '../../logic/task.dart';
import '../../user.dart';

class TodoCard extends StatefulWidget
{
  Task task;
  State state;
  TodoCard(this.task, this.state);

  @override
  _TodoCardState createState() => _TodoCardState();
}

class _TodoCardState extends State<TodoCard>
{
  @override
  Widget build(BuildContext context)
  {
    return Container
    (
      margin: EdgeInsets.only(left: 16.0, right: 16.0, bottom: 12.0),
      child: Material
      (
        elevation: 2.0,
        color: widget.task.done ? MyColors.blue : Colors.white,
        child: Material
        (
          color: Colors.transparent,
          child: InkWell
          (
            onTap: ()
            {
              setState(() => widget.task.done = !widget.task.done);
              
              if(widget.task.done) User.completedTasks.add(widget.task);
              else User.removeTask(widget.task.description);

              IOManager.saveCompletedTasks();
              widget.state.setState(() {});
            },
            child: Container
            (
              padding: EdgeInsets.all(16.0),
              child: Column
              (
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>
                [
                  /// Emoji text
                  Row
                  (
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>
                    [
                      /// Task emoji
                      Flexible
                      (
                        child: Text(widget.task.emoji, style: TextStyle(fontSize: 28.0)),
                      ),
                      // Share button
                   widget.task.done
    ? InkWell(
        onTap: () => SharePlus.instance.share(
          ShareParams(
            text: '${User.name ?? 'Someone'} has completed '
                '${widget.task.description} in their life!\n\n'
                'Download it here: '
                'https://play.google.com/store/apps/details?id=com.skuu.lifetodo',
          ),
        ),
        child: const Padding(
          padding: EdgeInsets.only(right: 12.0),
          child: Icon(Icons.share, color: Colors.white, size: 22.0),
        ),
      )
    : const SizedBox.shrink()

                      /*Expanded
                      (
                        child: Container
                        (
                          margin: EdgeInsets.only(left: 64.0),
                          child: Stack
                          (
                            children: <Widget>
                            [
                              Align
                              (
                                alignment: Alignment(-1.0, 0.0),
                                child: CircleAvatar(backgroundImage: AssetImage('res/me.png')),
                              ),
                              Align
                              (
                                alignment: Alignment(0.0, 0.0),
                                child: CircleAvatar(backgroundImage: AssetImage('res/me.png')),
                              ),
                              Align
                              (
                                alignment: Alignment(1.0, 0.0),
                                child: CircleAvatar(backgroundImage: AssetImage('res/me.png')),
                              ),
                            ],
                          )
                        ),
                      )*/ // TODO: friends integration
                    ],
                  ),
                  Padding(padding: EdgeInsets.only(bottom: 16.0)),
                  Row
                  (
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>
                    [
                      /// Task description
                      Flexible
                      (
                        child: Text
                        (
                          widget.task.description.endsWith('.') ?  widget.task.description :  widget.task.description + '.',
                          style: TextStyle(color: widget.task.done ? Colors.white : Colors.black, fontSize: 20.0, fontWeight: FontWeight.w500)
                        ),
                      ),
                      Checkbox
                      (
                        onChanged: (bool? newState)
                        {
                          setState(() => widget.task.done = newState!);
                          
                          if(newState!) User.completedTasks.add(widget.task);
                          else User.removeTask(widget.task.description);

                          IOManager.saveCompletedTasks();
                          widget.state.setState(() {});
                        },
                        activeColor: MyColors.blue,
                        value: widget.task.done,
                      ),
                    ],
                  )
                ],
              ),
            )
          ),
        )
      ),
    );
  }
}