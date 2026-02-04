import 'package:fpdart/fpdart.dart';

import '../errors/failure.dart';


typedef FutureResult<T> = TaskEither<Failure, T>;

