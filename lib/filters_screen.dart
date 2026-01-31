//import 'package:carthigan_diner/maindrawer.dart';
//import 'package:carthigan_diner/tabs_screen.dart';
import 'package:flutter/material.dart';

enum filter {gluttenfree, lactoseFree}
class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() {
    return _FiltersScreenState();
  }
}

class _FiltersScreenState extends State<FiltersScreen> {
  var _gluttenfreeFilterset = false;
  var _lactosefreeFilterset=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('your filters')),
       /* drawer: Maindrawer(
        onselectScreen: (identifier) {
          Navigator.of(context).pop();
          if (identifier == 'meals') {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (ctx) => TabsScreen()));
          }
        },
      ), */

      body: WillPopScope(
        onWillPop: () async {
          Navigator.of(context).pop({
            filter.gluttenfree:_gluttenfreeFilterset,
            filter.lactoseFree:_lactosefreeFilterset,

          });
          return false;
        },
        child: Column(
          children: [
            SwitchListTile(
              value: _gluttenfreeFilterset,
              onChanged: (ischecked) {
                setState(() {
                  _gluttenfreeFilterset = ischecked;
                });
              },
              title: Text(
                'glutten free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
              subtitle: Text(
                'only include glutten free meals',
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
              activeColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: EdgeInsets.only(left: 24, right: 33),
            ),
        
             
        
        
             SwitchListTile(
              value: _lactosefreeFilterset,
              onChanged: (ischecked) {
                setState(() {
                  _lactosefreeFilterset = ischecked;
                });
              },
              title: Text(
                'lactose free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
              subtitle: Text(
                'only include lactose free meals',
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                ),
              ),
              activeColor: Theme.of(context).colorScheme.tertiary,
              contentPadding: EdgeInsets.only(left: 24, right: 33),
            ),
        
        
        
          ],
        ),
      ),
    );
  }
}
