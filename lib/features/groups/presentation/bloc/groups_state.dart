part of 'groups_bloc.dart';

abstract class GroupsState extends Equatable {
  const GroupsState();

  @override
  List<Object> get props => [];
}

class GroupsInitial extends GroupsState {}

class GroupsLoading extends GroupsState {}

class GroupsLoaded extends GroupsState {
  final List<Group> groups;

  const GroupsLoaded(this.groups);

  @override
  List<Object> get props => [groups];
}

class GroupCreated extends GroupsState {
  final Group group;

  const GroupCreated(this.group);

  @override
  List<Object> get props => [group];
}

class GroupDetailsLoaded extends GroupsState {
  final Group group;
  final List<Member> members;

  const GroupDetailsLoaded(this.group, this.members);

  @override
  List<Object> get props => [group, members];
}

class GroupsError extends GroupsState {
  final String message;

  const GroupsError(this.message);

  @override
  List<Object> get props => [message];
}
