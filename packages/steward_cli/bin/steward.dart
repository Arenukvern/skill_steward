#!/usr/bin/env dart

import 'package:steward_cli/steward_cli.dart';

Future<void> main(List<String> arguments) async {
  await StewardCli().run(arguments);
}
