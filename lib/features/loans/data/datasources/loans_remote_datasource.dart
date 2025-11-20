import '../../../../core/config/api_config.dart';
import '../../../../core/network/http_client.dart';
import '../../../../core/error/exceptions.dart';
import '../models/loan_model.dart';
import '../models/repayment_model.dart';

abstract class LoansRemoteDataSource {
  Future<List<LoanModel>> getLoans(String userId);
  Future<LoanModel> getLoanById(String loanId);
  Future<LoanModel> requestLoan(LoanModel loan);
  Future<LoanModel> approveLoan(String loanId, bool approved, String? reason);
  Future<RepaymentModel> makeRepayment(RepaymentModel repayment);
  Future<List<RepaymentModel>> getLoanRepayments(String loanId);
  Future<List<LoanModel>> getPendingLoans(String adminUserId);
}

class LoansRemoteDataSourceImpl implements LoansRemoteDataSource {
  final HttpClient httpClient;

  LoansRemoteDataSourceImpl({required this.httpClient});

  @override
  Future<List<LoanModel>> getLoans(String userId) async {
    try {
      final response = await httpClient.get(ApiConfig.loans);

      if (response['success'] == true && response['data'] != null) {
        final loansData = response['data']['loans'] as List;
        return loansData.map((json) => LoanModel.fromJson(json)).toList();
      } else {
        throw ServerException(response['message'] ?? 'Failed to get loans');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get loans: ${e.toString()}');
    }
  }

  @override
  Future<LoanModel> getLoanById(String loanId) async {
    try {
      final response = await httpClient.get(ApiConfig.loanById(loanId));

      if (response['success'] == true && response['data'] != null) {
        return LoanModel.fromJson(response['data']['loan']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to get loan');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get loan: ${e.toString()}');
    }
  }

  @override
  Future<LoanModel> requestLoan(LoanModel loan) async {
    try {
      final response = await httpClient.post(
        ApiConfig.loans,
        loan.toJson(),
      );

      if (response['success'] == true && response['data'] != null) {
        return LoanModel.fromJson(response['data']['loan']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to request loan');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to request loan: ${e.toString()}');
    }
  }

  @override
  Future<LoanModel> approveLoan(String loanId, bool approved, String? reason) async {
    try {
      final body = <String, dynamic>{
        'approved': approved,
      };
      
      if (reason != null && reason.isNotEmpty) {
        body['reason'] = reason;
      }

      final response = await httpClient.put(
        ApiConfig.approveLoan(loanId),
        body,
      );

      if (response['success'] == true && response['data'] != null) {
        return LoanModel.fromJson(response['data']['loan']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to approve loan');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to approve loan: ${e.toString()}');
    }
  }

  @override
  Future<RepaymentModel> makeRepayment(RepaymentModel repayment) async {
    try {
      final response = await httpClient.post(
        ApiConfig.loanRepayments(repayment.loanId),
        repayment.toJson(),
      );

      if (response['success'] == true && response['data'] != null) {
        return RepaymentModel.fromJson(response['data']['repayment']);
      } else {
        throw ServerException(response['message'] ?? 'Failed to make repayment');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to make repayment: ${e.toString()}');
    }
  }

  @override
  Future<List<RepaymentModel>> getLoanRepayments(String loanId) async {
    try {
      final response = await httpClient.get(ApiConfig.loanRepayments(loanId));

      if (response['success'] == true && response['data'] != null) {
        final repaymentsData = response['data']['repayments'] as List;
        return repaymentsData
            .map((json) => RepaymentModel.fromJson(json))
            .toList();
      } else {
        throw ServerException(response['message'] ?? 'Failed to get repayments');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get repayments: ${e.toString()}');
    }
  }

  @override
  Future<List<LoanModel>> getPendingLoans(String adminUserId) async {
    try {
      final response = await httpClient.get(ApiConfig.pendingLoans);

      if (response['success'] == true && response['data'] != null) {
        final loansData = response['data']['loans'] as List;
        return loansData.map((json) => LoanModel.fromJson(json)).toList();
      } else {
        throw ServerException(response['message'] ?? 'Failed to get pending loans');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException('Failed to get pending loans: ${e.toString()}');
    }
  }
}
