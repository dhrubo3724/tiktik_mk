import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/mock_data_source.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final MockDataSource _dataSource;

  AuthBloc({MockDataSource? dataSource})
    : _dataSource = dataSource ?? MockDataSource(),
      super(const AuthState()) {
    on<CheckAuthEvent>(_onCheckAuth);
    on<LoginEvent>(_onLogin);
    on<RegisterEvent>(_onRegister);
    on<LogoutEvent>(_onLogout);
    on<LoginWithGoogleEvent>(_onLoginWithGoogle);
  }

  Future<void> _onCheckAuth(
    CheckAuthEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    await Future.delayed(const Duration(milliseconds: 1200));
    // For demo: always authenticated
    emit(
      state.copyWith(
        status: AuthStatus.authenticated,
        user: _dataSource.currentUser,
      ),
    );
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));
    await Future.delayed(const Duration(seconds: 1));
    if (event.password.length >= 6) {
      emit(
        state.copyWith(
          status: AuthStatus.authenticated,
          user: _dataSource.currentUser,
        ),
      );
    } else {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage:
              'Invalid credentials. Password must be at least 6 characters.',
        ),
      );
    }
  }

  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));
    await Future.delayed(const Duration(seconds: 1));
    emit(
      state.copyWith(
        status: AuthStatus.authenticated,
        user: _dataSource.currentUser,
      ),
    );
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));
    await Future.delayed(const Duration(milliseconds: 500));
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }

  Future<void> _onLoginWithGoogle(
    LoginWithGoogleEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    await Future.delayed(const Duration(seconds: 1));
    emit(
      state.copyWith(
        status: AuthStatus.authenticated,
        user: _dataSource.currentUser,
      ),
    );
  }
}
