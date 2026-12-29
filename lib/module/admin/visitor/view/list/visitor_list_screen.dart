import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:naseem/module/admin/visitor/view/list/widgets/visitor_card.dart';
import 'package:naseem/module/auth/core/controller/service/auth_service.dart';
import 'package:naseem/routes/args/add_visitor_args.dart';

import '../../../../../core/core.dart';
import '../../../../../core/utils/snackbar_manager.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_state_view.dart';
import '../../../../../core/widgets/load_more_button.dart';
import '../../../../../core/widgets/more_options/more_option_item.dart';
import '../../../../../core/widgets/more_options/more_options_sheet.dart';
import '../../../../../routes/router_path.dart';
import '../../../../staff/view/security/sheet/visitor_status_update_sheet.dart';
import '../../controller/bloc/bloc/visitor_list_bloc.dart';
import '../../controller/bloc/visitor_bloc.dart';

class VisitorListScreen extends StatefulWidget {
  const VisitorListScreen({
    super.key,
    this.unitId,
    this.residentId,
    this.leaseId,
    this.hasActiveLease = false,
  });

  final String? unitId;
  final String? residentId;
  final String? leaseId;
  final bool hasActiveLease;

  @override
  State<VisitorListScreen> createState() => _VisitorListScreenState();
}

class _VisitorListScreenState extends State<VisitorListScreen> {
  @override
  void initState() {
    super.initState();
    _getVisitors();
  }

  String? get _effectiveResidentId =>
      authentication.isResident
          ? (widget.residentId ?? authentication.profile?.id)
          : widget.residentId;

  String? get _effectiveUnitId =>
      authentication.isResident ? null : widget.unitId;

  bool get _canResidentAddVisitor =>
      widget.hasActiveLease &&
      (widget.unitId?.trim().isNotEmpty ?? false) &&
      (widget.leaseId?.trim().isNotEmpty ?? false) &&
      (_effectiveResidentId?.trim().isNotEmpty ?? false);

  void _getVisitors() {
    context.read<VisitorListBloc>().add(
      GetVisitorsEvent(
        orgId: authentication.profile?.orgId ?? '',
        unitId: _effectiveUnitId,
        residentId: _effectiveResidentId,
      ),
    );
  }

  void _loadMore() {
    context.read<VisitorListBloc>().add(
      LoadMoreVisitorsEvent(
        orgId: authentication.profile?.orgId ?? '',
        unitId: _effectiveUnitId,
        residentId: _effectiveResidentId,
      ),
    );
  }

  Future<void> _refreshVisitors() async {
    final bloc = context.read<VisitorListBloc>();

    // Listen before dispatching the event to avoid missing a fast response.
    final completed = bloc.stream.firstWhere(
      (state) => state is VisitorListSuccess || state is VisitorListFailed,
    );

    bloc.add(
      GetVisitorsEvent(
        orgId: authentication.profile?.orgId ?? '',
        unitId: _effectiveUnitId,
        residentId: _effectiveResidentId,
      ),
    );

    // If the current state is already loading, wait for the next result.
    // The stream subscription above is established before the event.
    await completed;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VisitorBloc, VisitorState>(
      listener: (context, state) {
        if (state is VisitorSuccess) {
          _getVisitors();
        } else if (state is VisitorStatusUpdated) {
          Snack.success('Visitor status updated successfully!');

          // Preserve the active organization and filters.
          _getVisitors();
        } else if (state is VisitorStatusUpdateFailed) {
          Snack.error(state.message);
        }
      },
      child: Scaffold(
        body: BlocBuilder<VisitorListBloc, VisitorListState>(
          builder: (context, state) {
            if (state is VisitorListInitial || state is VisitorListLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is VisitorListFailed) {
              return ErrorStateView(
                message: state.message,
                retryOnTap: _getVisitors,
              );
            }

            if (state is! VisitorListSuccess) {
              return authentication.isResident
                  ? const EmptyStateView(message: 'No visitors found')
                  : const SizedBox.shrink();
            }

            final visitors = state.visitors;

            return RefreshIndicator(
              onRefresh: _refreshVisitors,
              child: visitors.isEmpty
                  ? EmptyStateView(message: 'No visitors found')
                  : ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(
                        AppConsts.pSide,
                        0,
                        AppConsts.pSide,
                        40,
                      ),
                      itemCount:
                          visitors.length +
                          (state.hasMore ||
                                  state.isLoadingMore ||
                                  state.loadMoreError != null
                              ? 1
                              : 0),
                      itemBuilder: (context, index) {
                        // Pagination footer.
                        if (index == visitors.length) {
                          if (state.isLoadingMore) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }

                          if (state.loadMoreError != null) {
                            return LoadMoreButton(
                              onTap: _loadMore,
                              isError: true,
                              title: 'Retry',
                            );
                          }

                          if (!state.hasMore) {
                            return const SizedBox(height: 20);
                          }

                          return LoadMoreButton(onTap: _loadMore);
                        }

                        final visitor = visitors[index];

                        return GestureDetector(
                          onTap: () {
                            // if (!widget.isFromResident) {
                            //   showVisitorStatusUpdateSheet(
                            //     context,
                            //     visitor,
                            //     true,
                            //   );
                            // }

                            if (authentication.isResident) return;

                            MoreOptionsBottomSheet.show(
                              context: context,
                              title: 'Visitor Options',

                              items: [
                                MoreOptionItem(
                                  title: 'Update Status',
                                  icon: Icons.sync,
                                  onTap: () {
                                    showVisitorStatusUpdateSheet(
                                      context,
                                      visitor,
                                      true,
                                    );
                                  },
                                ),
                                MoreOptionItem(
                                  title: 'Edit Visitor',
                                  icon: Icons.edit_outlined,
                                  onTap: () {
                                    context.push(
                                      RouterPath.addVisitor,
                                      extra: AddVisitorArgs(
                                        isResident: authentication.isResident,
                                        isEdit: true,
                                        visitor: visitor,
                                      ),
                                    );
                                  },
                                ),

                                MoreOptionItem(
                                  title: 'Delete Visitor',
                                  icon: Icons.delete_outline_rounded,
                                  isDestructive: true,
                                  confirmTitle: 'Delete Visitor?',
                                  confirmMessage:
                                      'Are you sure you want to delete ?',

                                  onTap: () async {
                                    context.read<VisitorBloc>().add(
                                      DeleteVisitorEvent(
                                        visitor.id,
                                        authentication.profile?.id ?? "",
                                      ),
                                    );
                                  },
                                ),
                              ],
                            );
                          },
                          child: VisitorCard(visitor: visitor),
                        );
                      },
                    ),
            );
          },
        ),
        floatingActionButton:
            authentication.isResident && !_canResidentAddVisitor
            ? null
            : FloatingAddButton(
                title: 'Add Visitor',
                onTap: () async {
                  final result = await context.push<bool>(
                    '/add-visitor',
                    extra: AddVisitorArgs(
                      isResident: authentication.isResident,
                      leaseId: authentication.isResident
                          ? widget.leaseId
                          : null,
                      residentId: authentication.isResident
                          ? _effectiveResidentId
                          : null,
                      unitId: authentication.isResident ? widget.unitId : null,
                    ),
                  );

                  if (!mounted) return;

                  if (result == true) {
                    _getVisitors();
                  }
                },
              ),
      ),
    );
  }
}
