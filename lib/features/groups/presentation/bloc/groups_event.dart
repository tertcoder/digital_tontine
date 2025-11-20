part of 'groups_bloc.dart';

abstract class GroupsEvent extends Equatable {
  const GroupsEvent();

  @override
  List<Object> get props => [];
}

class GetGroupsRequested extends GroupsEvent {
  final String userId;

  const GetGroupsRequested({required this.userId});

  @override
  List<Object> get props => [userId];
}

class CreateGroupRequested extends GroupsEvent {
  final Group group;

  const CreateGroupRequested({required this.group});

  @override
  List<Object> get props => [group];
}

class GroupSelected extends GroupsEvent {
  final Group group;

  const GroupSelected({required this.group});

  @override
  List<Object> get props => [group];
}
