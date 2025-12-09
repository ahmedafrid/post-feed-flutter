import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/error_dialogue/error_dialogue_widget.dart';
import '/components/loader/loader_widget.dart';
import '/components/post_card/post_card_widget.dart';
import '/components/success_dialogue/success_dialogue_widget.dart';
import '/components/toggle_theme_switch/toggle_theme_switch_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  Local state fields for this page.

  bool isPostsLoading = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Action Block - fetchPosts] action in home widget.
  bool? isPostsFetched;
  // Stores action output result for [Action Block - fetchPosts] action in ListView widget.
  bool? isPostFetchedinPullDown;
  // Model for loader component.
  late LoaderModel loaderModel;
  // Model for toggleThemeSwitch component.
  late ToggleThemeSwitchModel toggleThemeSwitchModel;

  @override
  void initState(BuildContext context) {
    loaderModel = createModel(context, () => LoaderModel());
    toggleThemeSwitchModel =
        createModel(context, () => ToggleThemeSwitchModel());
  }

  @override
  void dispose() {
    loaderModel.dispose();
    toggleThemeSwitchModel.dispose();
  }

  /// Action blocks.
  Future<bool?> fetchPosts(BuildContext context) async {
    ApiCallResponse? getPostsApiResponse;

    getPostsApiResponse = await PostsApiGroup.getPostsCall.call();

    if ((getPostsApiResponse?.succeeded ?? true)) {
      // Updating the app state to store the posts and timestamp in persistent storage using SharedPreferences.
      FFAppState().postsCache = ((getPostsApiResponse?.jsonBody ?? '')
              .toList()
              .map<PostModelStruct?>(PostModelStruct.maybeFromMap)
              .toList() as Iterable<PostModelStruct?>)
          .withoutNulls
          .toList()
          .cast<PostModelStruct>();
      FFAppState().lastFetchedTime = getCurrentTimestamp;
      return true;
    } else {
      return false;
    }
  }
}
