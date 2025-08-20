import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import '../../domain/entities/question.dart';

enum GameMode { singleplayer, multiplayer }
enum GameState { waiting, playing, paused, answering, ended }
enum Team { A, B }

class GameProvider extends ChangeNotifier {
  GameMode _gameMode = GameMode.multiplayer;
  GameState _gameState = GameState.waiting;
  
  List<Question> _questions = [];
  List<Question> _shuffledQuestions = [];
  int _currentQuestionIndex = 0;
  Question? _currentQuestion;
  
  List<String> _selectedCategories = [];
  
  int _teamAScore = 0;
  int _teamBScore = 0;
  Team? _currentTeam;
  
  int _timeLeft = 30;
  Timer? _timer;
  
  String? _selectedAnswer;
  bool _showAnswer = false;
  
  // Getters
  GameMode get gameMode => _gameMode;
  GameState get gameState => _gameState;
  List<Question> get questions => _questions;
  Question? get currentQuestion => _currentQuestion;
  List<String> get selectedCategories => _selectedCategories;
  int get teamAScore => _teamAScore;
  int get teamBScore => _teamBScore;
  Team? get currentTeam => _currentTeam;
  int get timeLeft => _timeLeft;
  String? get selectedAnswer => _selectedAnswer;
  bool get showAnswer => _showAnswer;
  int get currentQuestionIndex => _currentQuestionIndex;
  int get totalQuestions => _shuffledQuestions.length;

  void setGameMode(GameMode mode) {
    _gameMode = mode;
    notifyListeners();
  }

  void setSelectedCategories(List<String> categories) {
    _selectedCategories = categories;
    notifyListeners();
  }

  void initializeGame(List<Question> allQuestions, int timePerQuestion) {
    _questions = allQuestions;
    _filterAndShuffleQuestions();
    _resetGameState();
    _timeLeft = timePerQuestion;
    
    if (_shuffledQuestions.isNotEmpty) {
      _currentQuestion = _shuffledQuestions[0];
      _gameState = GameState.playing;
      
      if (_gameMode == GameMode.singleplayer) {
        _currentTeam = Team.A;
      }
      
      _startTimer(timePerQuestion);
    }
    
    notifyListeners();
  }

  void _filterAndShuffleQuestions() {
    List<Question> filteredQuestions;
    
    if (_selectedCategories.isEmpty || _selectedCategories.contains('all')) {
      filteredQuestions = List.from(_questions);
    } else {
      filteredQuestions = _questions
          .where((q) => _selectedCategories.contains(q.category))
          .toList();
    }
    
    _shuffledQuestions = List.from(filteredQuestions);
    _shuffledQuestions.shuffle(Random());
  }

  void _resetGameState() {
    _currentQuestionIndex = 0;
    _currentQuestion = null;
    _teamAScore = 0;
    _teamBScore = 0;
    _currentTeam = null;
    _selectedAnswer = null;
    _showAnswer = false;
    _gameState = GameState.waiting;
    _stopTimer();
  }

  void selectTeam(Team team) {
    if (_gameMode == GameMode.singleplayer || _gameState != GameState.playing) {
      return;
    }
    
    _currentTeam = team;
    _gameState = GameState.answering;
    _stopTimer();
    notifyListeners();
  }

  void selectAnswer(String answer, int timePerQuestion, int pointsCorrect, int pointsIncorrect) {
    if (_gameState != GameState.answering && _gameMode != GameMode.singleplayer) {
      return;
    }
    
    _selectedAnswer = answer;
    _showAnswer = true;
    _stopTimer();
    
    final isCorrect = answer == _currentQuestion?.correctAnswer;
    
    if (_gameMode == GameMode.singleplayer) {
      if (isCorrect) {
        _teamAScore += pointsCorrect;
      } else {
        _teamAScore = max(0, _teamAScore - pointsIncorrect);
      }
    } else {
      if (_currentTeam != null) {
        if (isCorrect) {
          if (_currentTeam == Team.A) {
            _teamAScore += pointsCorrect;
          } else {
            _teamBScore += pointsCorrect;
          }
        } else {
          if (_currentTeam == Team.A) {
            _teamAScore = max(0, _teamAScore - pointsIncorrect);
          } else {
            _teamBScore = max(0, _teamBScore - pointsIncorrect);
          }
        }
      }
    }
    
    // Aguardar um pouco antes de ir para a próxima pergunta
    Timer(const Duration(seconds: 3), () {
      nextQuestion(timePerQuestion);
    });
    
    notifyListeners();
  }

  void nextQuestion(int timePerQuestion) {
    _currentQuestionIndex++;
    _selectedAnswer = null;
    _showAnswer = false;
    _currentTeam = null;
    
    if (_currentQuestionIndex >= _shuffledQuestions.length) {
      _endGame();
    } else {
      _currentQuestion = _shuffledQuestions[_currentQuestionIndex];
      _gameState = GameState.playing;
      _timeLeft = timePerQuestion;
      
      if (_gameMode == GameMode.singleplayer) {
        _currentTeam = Team.A;
      }
      
      _startTimer(timePerQuestion);
    }
    
    notifyListeners();
  }

  void pauseGame() {
    if (_gameState == GameState.playing) {
      _gameState = GameState.paused;
      _stopTimer();
      notifyListeners();
    }
  }

  void resumeGame() {
    if (_gameState == GameState.paused) {
      _gameState = GameState.playing;
      _startTimer(_timeLeft);
      notifyListeners();
    }
  }

  void skipQuestion(int timePerQuestion) {
    nextQuestion(timePerQuestion);
  }

  void _startTimer(int duration) {
    _timeLeft = duration;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _timeLeft--;
      notifyListeners();
      
      if (_timeLeft <= 0) {
        _stopTimer();
        if (_gameMode == GameMode.singleplayer) {
          nextQuestion(duration);
        } else {
          // No modo multiplayer, voltar ao estado de espera por seleção de equipe
          _gameState = GameState.playing;
          _currentTeam = null;
          _timeLeft = duration;
          _startTimer(duration);
        }
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _endGame() {
    _gameState = GameState.ended;
    _stopTimer();
    notifyListeners();
  }

  void resetGame() {
    _resetGameState();
    notifyListeners();
  }

  String getWinner(String teamAName, String teamBName) {
    if (_teamAScore > _teamBScore) {
      return teamAName;
    } else if (_teamBScore > _teamAScore) {
      return teamBName;
    } else {
      return 'Empate';
    }
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}

