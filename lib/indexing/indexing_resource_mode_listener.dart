import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/indexing/models/indexing_resource_policy.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';

/// בחירה מפורשת במשאבי האינדוקס — מלחצן "מצב חסכוני" בחלונית ההתקדמות או
/// מההגדרות — חלה מיד על האינדוקס הרץ ומסמנת את הלחצן (issue #7735).
/// "אוטומטי" נבחר מחדש בתחילת הריצה הבאה, ובלי ריצה הבחירה רק נשמרת.
BlocListener<SettingsBloc, SettingsState> indexingResourceModeListener() =>
    BlocListener<SettingsBloc, SettingsState>(
      listenWhen: (previous, current) =>
          previous.indexingResourceMode != current.indexingResourceMode,
      listener: (context, state) {
        final indexingBloc = context.read<IndexingBloc>();
        if (indexingBloc.state is! IndexingInProgress) return;
        final economy = switch (state.indexingResourceMode) {
          IndexingResourceMode.economy => true,
          IndexingResourceMode.normal => false,
          IndexingResourceMode.automatic => null,
        };
        if (economy != null) indexingBloc.add(SetEconomyIndexing(economy));
      },
    );
