import '../../../../core/config/api_config.dart';
import '../../../../core/network/http_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/contribution_model.dart';
import '../models/savings_summary_model.dart';

abstract class SavingsRemoteDataSource {
  Future<SavingsSummaryModel> getSavingsSummary(String userId);
  Future<List<ContributionModel>> getContributions(String userId);
  Future<ContributionModel> makeContribution(ContributionModel contribution);
  Future<List<ContributionModel>> getGroupContributions(String groupId);
}

class SavingsRemoteDataSourceImpl implements SavingsRemoteDataSource {
  final HttpClient httpClient;

  SavingsRemoteDataSourceImpl({required this.httpClient});

  @override
  Future<SavingsSummaryModel> getSavingsSummary(String userId) async {
    try {
      final response = await httpClient.get(ApiConfig.contributionsSummary);

      if (response['success'] == true && response['data'] != null) {
        return SavingsSummaryModel.fromJson(response['data']['summary']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to get savings summary');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get savings summary: ${e.toString()}');
    }
  }

  @override
  Future<List<ContributionModel>> getContributions(String userId) async {
    try {
      final response = await httpClient.get(ApiConfig.contributions);

      if (response['success'] == true && response['data'] != null) {
        final contributionsData = response['data']['contributions'] as List;
        return contributionsData
            .map((json) => ContributionModel.fromJson(json))
            .toList();
      } else {
        throw ServerException(response['message'] ?? 'Failed to get contributions');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get contributions: ${e.toString()}');
    }
  }

  @override
  Future<ContributionModel> makeContribution(ContributionModel contribution) async {
    try {
      final response = await httpClient.post(
        ApiConfig.contributions,
        contribution.toJson(),
      );

      if (response['success'] == true && response['data'] != null) {
        return ContributionModel.fromJson(response['data']['contribution']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to make contribution');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to make contribution: ${e.toString()}');
    }
  }

  @override
  Future<List<ContributionModel>> getGroupContributions(String groupId) async {
    try {
      final response = await httpClient.get(ApiConfig.groupContributions(groupId));

      if (response['success'] == true && response['data'] != null) {
        final contributionsData = response['data']['contributions'] as List;
        return contributionsData
            .map((json) => ContributionModel.fromJson(json))
            .toList();
      } else {
        throw ServerException(response['message'] ?? 'Failed to get group contributions');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get group contributions: ${e.toString()}');
    }
  }
}
