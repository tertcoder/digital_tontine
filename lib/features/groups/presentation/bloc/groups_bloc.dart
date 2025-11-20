import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/group.dart';
import '../../domain/entities/member.dart';
import '../../domain/usecases/get_groups_usecase.dart';
import '../../domain/usecases/create_group_usecase.dart';

part 'groups_event.dart';
part 'groups_state.dart';

class GroupsBloc extends Bloc<GroupsEvent, GroupsState> {
  final GetGroupsUsecase getGroupsUsecase;
  final CreateGroupUsecase createGroupUsecase;

  GroupsBloc({
    required this.getGroupsUsecase,
    required this.createGroupUsecase,
  }) : super(GroupsInitial()) {
    on<GetGroupsRequested>(_onGetGroupsRequested);
    on<CreateGroupRequested>(_onCreateGroupRequested);
    on<GroupSelected>(_onGroupSelected);
  }

  Future<void> _onGetGroupsRequested(
    GetGroupsRequested event,
    Emitter<GroupsState> emit,
  ) async {
    emit(GroupsLoading());
    
    final result = await getGroupsUsecase(
      GetGroupsParams(userId: event.userId),
    );
    
    result.fold(
      (failure) => emit(GroupsError(failure.message)),
      (groups) => emit(GroupsLoaded(groups)),
    );
  }

  Future<void> _onCreateGroupRequested(
    CreateGroupRequested event,
    Emitter<GroupsState> emit,
  ) async {
    emit(GroupsLoading());
    
    final result = await createGroupUsecase(
      CreateGroupParams(group: event.group),
    );
    
    result.fold(
      (failure) => emit(GroupsError(failure.message)),
      (group) => emit(GroupCreated(group)),
    );
  }

  void _onGroupSelected(
    GroupSelected event,
    Emitter<GroupsState> emit,
  ) {
    emit(GroupDetailsLoaded(event.group, const [])); // Empty members list initially
  }
}
