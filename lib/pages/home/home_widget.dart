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
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'home_model.dart';
export 'home_model.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  static String routeName = 'home';
  static String routePath = '/home';

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  late HomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      // Conditions to validate:
      // 1. Ensure the cache exists.
      // 2. Calculate the time elapsed since the last fetch (in minutes).
      if ((FFAppState().postsCache.length > 1) &&
          (functions.hasTimeExpired(FFAppState().lastFetchedTime!, 60) ==
              false)) {
        await showModalBottomSheet(
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          enableDrag: false,
          context: context,
          builder: (context) {
            return GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: Padding(
                padding: MediaQuery.viewInsetsOf(context),
                child: SuccessDialogueWidget(
                  message: 'Posts loaded from cache.',
                  retryAction: () async {},
                ),
              ),
            );
          },
        ).then((value) => safeSetState(() {}));

        _model.isPostsLoading = false;
        safeSetState(() {});
        return;
      } else {
        _model.isPostsFetched = await _model.fetchPosts(context);
        if (_model.isPostsFetched == false) {
          // Handling API failures by showing an error component in the bottom sheet.
          await showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            enableDrag: false,
            context: context,
            builder: (context) {
              return GestureDetector(
                onTap: () {
                  FocusScope.of(context).unfocus();
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                child: Padding(
                  padding: MediaQuery.viewInsetsOf(context),
                  child: ErrorDialogueWidget(
                    message: '',
                    retryAction: () async {
                      await _model.fetchPosts(context);
                    },
                  ),
                ),
              );
            },
          ).then((value) => safeSetState(() {}));

          return;
        } else {
          _model.isPostsLoading = false;
          safeSetState(() {});
          return;
        }
      }
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          title: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 14.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    context.pushNamed(
                      OnboardingWidget.routeName,
                      extra: <String, dynamic>{
                        kTransitionInfoKey: TransitionInfo(
                          hasTransition: true,
                          transitionType: PageTransitionType.fade,
                          duration: Duration(milliseconds: 0),
                        ),
                      },
                    );
                  },
                  child: Text(
                    'PostFeed',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .headlineMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).white,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .fontStyle,
                        ),
                  ),
                ),
                wrapWithModel(
                  model: _model.toggleThemeSwitchModel,
                  updateCallback: () => safeSetState(() {}),
                  child: ToggleThemeSwitchWidget(),
                ),
              ],
            ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Builder(
            builder: (context) {
              if (!_model.isPostsLoading) {
                return
                    // TODO: For production, I would implement infinite scrolling to fetch posts progressively.
                    Builder(
                  builder: (context) {
                    final postItem = FFAppState().postsCache.toList();

                    return RefreshIndicator(
                      key: Key('RefreshIndicator_2v5wwpa9'),
                      onRefresh: () async {
                        _model.isPostFetchedinPullDown =
                            await _model.fetchPosts(context);
                        if (_model.isPostFetchedinPullDown == false) {
                          // Handling API failures by showing an error component in the bottom sheet.
                          await showModalBottomSheet(
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            enableDrag: false,
                            context: context,
                            builder: (context) {
                              return GestureDetector(
                                onTap: () {
                                  FocusScope.of(context).unfocus();
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                child: Padding(
                                  padding: MediaQuery.viewInsetsOf(context),
                                  child: ErrorDialogueWidget(
                                    message: '',
                                    retryAction: () async {
                                      await _model.fetchPosts(context);
                                    },
                                  ),
                                ),
                              );
                            },
                          ).then((value) => safeSetState(() {}));

                          return;
                        } else {
                          return;
                        }
                      },
                      child: ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          0,
                          16.0,
                          0,
                          24.0,
                        ),
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: postItem.length,
                        separatorBuilder: (_, __) => SizedBox(height: 12.0),
                        itemBuilder: (context, postItemIndex) {
                          final postItemItem = postItem[postItemIndex];
                          return
                              // In production, I’d add a hero animation when navigating to the details screen.
                              Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: PostCardWidget(
                              key: Key(
                                  'Key1my_${postItemIndex}_of_${postItem.length}'),
                              currentPost: postItemItem,
                              onTapAction: () async {
                                context.pushNamed(
                                  DetailsWidget.routeName,
                                  queryParameters: {
                                    'postItem': serializeParam(
                                      postItemItem,
                                      ParamType.DataStruct,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              } else {
                return wrapWithModel(
                  model: _model.loaderModel,
                  updateCallback: () => safeSetState(() {}),
                  child: LoaderWidget(),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
