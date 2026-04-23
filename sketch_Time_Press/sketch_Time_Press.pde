import processing.sound.*;

//Classes
Dot DotStart;
Dot DotGame;
Border Border;
MachPart[] MachPart;
GameButtons GameButtonsStart;
GameButtons[] GameButtons;
RecycleVisual RecycleVisual;
TransitionVisual TransitionVisual;
MenuButton MenuButtonRestart;
MenuButton MenuButtonQuit;
InGameUI InGameUI;
Timer Timer;
//
//Variables
//
//Game States
//
final int START = 1;
final int GAMEPLAY = 2;
final int LEVELUP = 3;
final int RESTART = 4;
final int GAMEOVER = 5;
int state;
//
//Game StateBooleans
boolean startGame = false;
boolean quitGame = false;
boolean gameIntroAnimation = false;
boolean gameStateStart = false;
boolean gameStateEnd = false;
boolean lvlUpfinish = false;
boolean restart = false;
boolean restartFinish = false;
boolean gameOver = false;
boolean startKey = false;
//
//Schriften
PFont HelveticaBold;
PFont HelveticaLight;
PFont HelveticaItalic;
float fontSize = 20;
//
//Colors
color colWhite = #F0F0F0;
color col1 = #1E1E1E;
//
//Grundlegende Spiele Masse
float dotWidth = 80;
float spacing = 20;
//
//Maschienen Teile
int numberOfParts = 1; //Weite des Levels Bestimmen <––––––
float GameWidth; //Breite des Spielfelds
float MachPartPos = dotWidth+spacing;
float MachPartWdt = GameWidth/numberOfParts;
//
//GameButtons
float GameBtnPos = dotWidth+spacing;
float GameBtnWdt = GameWidth/numberOfParts;
color GameBtnCol = 100;
float GameButtonSpeed = 0;
//
//Steps
float stepsPos = (dotWidth+spacing)+(GameWidth/numberOfParts/2);
int gameState = 0;
//Move Steps
int stepAmmount = 0;
//
//Dot / Spielfigur
float dotSpeed = 0;
float currStepsDist = dotWidth+spacing;
float endDotPos = width-dotWidth-spacing;
color dotColor = col1;
//
//Timer
int playTime = 0;
int upTimerStart = 0;
//
//Sound
int playClickSound = 0;
float themeVolume = 1;
import processing.sound.*;
SoundFile Theme;
SoundFile Click;
SoundFile Smash;
SoundFile Atmo;
//
//Score
//
//Highscore
int HighestLevel = 0;
int HighstoreTime = 0;



void setup () {
  //––– Screen Setings
  //surface.setResizable(true);
  //size(1600, 900); //MIN. 700 Height!
  fullScreen();
  //––– Set Variables
  GameWidth = width-200;
  //––– Set State
  setState(START);
  //––– Set Type
  HelveticaBold = createFont("assets/fonts/HelveticaNeueBold.ttf", 20);
  HelveticaItalic = createFont("assets/fonts/HelveticaNeueBoldItalic.ttf", 20);
  HelveticaLight = createFont("assets/fonts/HelveticaNeueLight.ttf", 20);
}



void draw () {
  //LevelCondition
  if ((state == LEVELUP && lvlUpfinish == true) || (state == RESTART && restartFinish == true) || (state == START && startGame == true)) {
    setState(GAMEPLAY);
  } else if ((state == GAMEPLAY || state == GAMEOVER) && quitGame == true) {
    setState(START);
  } else if ((state == GAMEPLAY || state == GAMEOVER) && restart == true) {
    setState(RESTART);
  } else if (state == GAMEPLAY && gameStateEnd == true) {
    setState(LEVELUP);
  } else if (state == GAMEPLAY && gameOver == true) {
    setState(GAMEOVER);
  }
  //LevelDraw
  if (state == START) {
    drawStartState();
  } else if (state == GAMEPLAY) {
    drawGameplayState();
  } else if (state == LEVELUP) {
    drawLVLUPState();
  } else if (state == RESTART) {
    drawRestartState();
  } else if (state == GAMEOVER) {
    drawGameoverState();
  };
}
// –––
//START-STATE
//START-STATE
//START-STATE
//START-STATE
// –––
void drawStartState() {
  //–––
  //Update
  //–––
  DotStart.moveStartScreen(GameButtonsStart.moveButtonStart());
  if (GameButtonsStart.buttonPress() == true) {
    playClickSound += 1;
    if (playClickSound == 1) {
      Click.play();
    }
    TransitionVisual.moveClose();
    if (TransitionVisual.moveClose() == true) {
      //Sound
      startGame = true;
      Theme.loop();
    }
  }
  //–––
  //Draw
  //–––
  background (col1);
  GameButtonsStart.moveButtonStart();
  GameButtonsStart.buttonPress();
  //DrawText
  GameButtonsStart.display();
  textFont(HelveticaBold);
  textAlign(CENTER);
  fill (colWhite);
  //Titel
  textSize(365);
  text("Τ", width/2-527, height/2+130);
  text("Υ", width/2-275, height/2+130);
  text("Π", width/2-15, height/2+130);
  text("Ο", width/2+270, height/2+130);
  text("Σ", width/2+520, height/2+130);
  //Subtext
  textSize(20);
  text("CLICK THE      TO START GAME", width/2, height-50);
  text("TIME", width/2-280, height/2-160);
  text("PRESS", width/2+280, height/2-160);
  textFont(HelveticaLight);
  textSize(37);
  text("×", width/2-27, height-48);
  //DrawDot
  DotStart.display(col1);
  TransitionVisual.display();
}
// –––
//GAMEPLAY-STATE
//GAMEPLAY-STATE
//GAMEPLAY-STATE
//GAMEPLAY-STATE
// –––
void drawGameplayState() {
  //println("CurrentNumber", numberOfParts);
  //println("BUTTON IS",GameButtons[0].buttonPress());
  //println("CLICK", playClickSound);
  //println(DotGame.display(dotColor));
  //println(MachPart[0].display());
  //println(Steps[numberOfParts-1].display());
  //println(Steps[numberOfParts/2].display());
  //
  background (colWhite);
  //
  //–––
  //Update
  //–––
  //startSequence – OpenGate
  gameIntroAnimation = true;
  if (gameIntroAnimation == true) {
    RecycleVisual.moveOpen();
    if (RecycleVisual.moveOpen() == true) {
      gameIntroAnimation = false;
    }
  }
  //UI Updates
  //Quit Game
  if (MenuButtonQuit.pressed() == true) {
    TransitionVisual.moveClose();
    themeVolume -= 0.01;
    if (themeVolume <= 0) {
      themeVolume = 0;
    }
    if (TransitionVisual.moveClose() == true) {
      Theme.stop();
      quitGame = true;
    }
  }
  //Restart Game
  if (MenuButtonRestart.pressed() == true) {
    RecycleVisual.moveClose();
    if (RecycleVisual.moveClose() == true) {
      if (!Smash.isPlaying()) {
        Smash.play();
      }
      restart = true;
    }
  }
  //println("INTRO", gameIntroAnimation);
  //
  //StartCycle
  //
  if (startKey == true && gameStateStart == false && DotGame.display(dotColor) < width-dotWidth/2-spacing/2 && gameIntroAnimation == false) {
    gameStateStart = true;
    InGameUI.moveOut();
    upTimerStart = 0;
    //Speed of GameButtons Initialise
    for (int i=0; i < MachPart.length; i++) {
      GameButtons[i].initializeSpeed(2); //Speed adjustment here <––––
    }
    gameState += 1;
    currStepsDist = currStepsDist+GameWidth/numberOfParts/2;
  }
  //println("GameState", gameStateStart);
  if (gameStateStart == true) {
    //start Moving Buttons
    for (int i=0; i < MachPart.length; i++) {
      GameButtons[i].moveButton();
    }
    //Stop When State Change
    if (MenuButtonRestart.pressed() == false && MenuButtonQuit.pressed() == false) {
      Timer.StartTimer();
      MoveNext();
    } else {
      Timer.StopTimer();
      dotSpeed = 0;
    }
    //
    //Game Over
    if (Timer.StartTimer() == true && gameStateStart == true) {
      TransitionVisual.moveClose();
      themeVolume -= 0.02;
      if (themeVolume <= 0) {
        themeVolume = 0;
      }
      if (TransitionVisual.moveClose() == true) {
        gameOver = true;
      }
    }
    if (Timer.StartTimer() == false) {
      //move next
      if (MenuButtonRestart.pressed() == false && MenuButtonQuit.pressed() == false) {
        if (upTimerStart < second()) {
          playTime += 1;
        }
      }
      upTimerStart = second();
    }
  }
  //
  //Game Blocks
  //
  //println("ButtonState", GameButtons[0].buttonPress());
  //println("PressState", MachPart[0].Press());
  if (gameState > 0 && gameState <= numberOfParts) {
    GameButtons[gameState-1].buttonPress();
    if (GameButtons[gameState-1].buttonPress() == true) {
      MachPart[gameState-1].Press();
      //Sound
      playClickSound += 1;
      dotColor = colWhite;
      if (MachPart[gameState-1].Press() == true) {
        dotColor = col1;
        gameState += 1;
        currStepsDist = currStepsDist+GameWidth/numberOfParts/2*2;
      }
    }
  }
  if (gameState >= numberOfParts && gameStateStart == true) {
    GameButtons[numberOfParts-1].buttonPress();
    if (GameButtons[numberOfParts-1].buttonPress() == true) {
      currStepsDist = width-dotWidth/2-spacing/2;
    }
    //println(frameCount+" current-Step distance", currStepsDist);
  }
  //
  //Game Cycle Finish
  if (DotGame.display(dotColor) >= width-dotWidth/2-spacing/2) {
    //EndSequence
    gameStateStart = false;
    RecycleVisual.moveClose();
    if (RecycleVisual.moveClose() == true) {
      gameStateEnd = true;
      //Sound
      if (!Smash.isPlaying()) {
        Smash.play();
      }
    }
  }
  //println("ENDCYCLE", gameStateEnd);
  //
  //EndCycle
  //
  //–––
  //Draw
  //–––
  //
  //Borders/Dot/Visual zeichnen
  Border.display();
  //Maschienen Elemente zeichnen
  for (int i=0; i < MachPart.length; i++) {
    MachPart[i].display();
  }
  //Buttons Zeichnen
  for (int i=0; i < GameButtons.length; i++) {
    GameButtons[i].display();
  }
  //Spiel Figur Zeichnen
  DotGame.display(dotColor);
  if (numberOfParts < 3) {
    InGameUI.display();
  }
  RecycleVisual.display();
  //DrawUI
  MenuButtonRestart.display(width/2-280, 50, 170, "RESTART GAME");
  MenuButtonRestart.pressed();
  MenuButtonQuit.display(width/2+280, 50, 130, "QUIT GAME");
  MenuButtonQuit.pressed();
  Timer.display(playTime);
  textFont(HelveticaBold);
  textAlign(CENTER);
  fill (colWhite);
  textSize(20);
  text("LEVEL "+ numberOfParts, width/2, height/2-dotWidth-spacing);
  TransitionVisual.display();
  //Sound
  if (playClickSound == 1) {
    Click.play();
  }
  if (playClickSound == 10) {
    Smash.play();
  }
  if (playClickSound == 25) {
    playClickSound = 0;
  }
  Theme.amp(themeVolume);
}
//ButtonMoveFunction
void MoveNext () {
  if (state == GAMEPLAY) {
    if (DotGame.display(dotColor) < currStepsDist && gameStateStart == true) {
      dotSpeed = 10;
      DotGame.moveStartCycle(dotSpeed);
    }
    //println("GOAL_POS", currStepsDist);
    //println("CURR_POS", DotGame.display(dotColor));
  }
}
//StartButton
void keyReleased() {
  if (state == GAMEPLAY) {
    if (key == ' ' && gameStateStart == false && DotGame.display(dotColor) < width-dotWidth/2-spacing/2 && gameIntroAnimation == false) {
      startKey = true;
    } else {
      startKey = false;
    }
  }
}
//–––
//LVUP-STATE
//LVUP-STATE
//LVUP-STATE
//LVUP-STATE
//–––
void drawLVLUPState() {
  background(col1);
  numberOfParts += 1;
  lvlUpfinish = true;
}
//–––
//RESTART-STATE
//RESTART-STATE
//RESTART-STATE
//RESTART-STATE
//–––
void drawRestartState() {
  background(col1);
  numberOfParts = 1;
  restartFinish = true;
  playTime = 0;
}
//–––
//GAMEOVER-STATE
//GAMEOVER-STATE
//GAMEOVER-STATE
//GAMEOVER-STATE
//–––
void drawGameoverState() {
  //–––
  //Update
  //–––
  if (MenuButtonQuit.pressed() == true) {
    TransitionVisual.moveClose();
    themeVolume -= 0.002;
    if (themeVolume <= 0) {
      themeVolume = 0;
    }
    if (TransitionVisual.moveClose() == true) {
      Theme.stop();
      quitGame = true;
    }
  }
  if (MenuButtonRestart.pressed() == true) {
    TransitionVisual.moveClose();
    themeVolume -= 0.002;
    if (themeVolume <= 0) {
      themeVolume = 0;
    }
    if (TransitionVisual.moveClose() == true) {
      restart = true;
      Theme.loop();
    }
  }
  //–––
  //Draw
  //–––
  background(col1);
  // Highscore input
  if (numberOfParts > HighestLevel) {
    HighestLevel = numberOfParts;
    HighstoreTime = playTime;
  }
  //Draw Buttons
  MenuButtonRestart.display(width/2-280, 50, 170, "RESTART GAME");
  MenuButtonRestart.pressed();
  MenuButtonQuit.display(width/2+280, 50, 130, "QUIT GAME");
  MenuButtonQuit.pressed();
  //DrawText
  //Titel
  textFont(HelveticaBold);
  textAlign(CENTER);
  fill (colWhite);
  textSize(260);
  text("TOO SLOW", width/2, height/2+50);
  //Inprint
  textSize(20);
  text("A GAME BY BASIL KNILL", width/5, height-50);
  text("SOUNDDESIGN BY MARVIN MATA", width/2, height-50);
  text("TYPEFACE HELVETICA", width/5*4, height-50);
  //Score
  text("LEVEL " + numberOfParts + " . " + playTime +" SECONDS", width/2, height/2-250);
  text("HIGHSCORE\nLEVEL " + HighestLevel + " . " + HighstoreTime +" SECONDS", width/2, height/2+200);
  //Draw Transition
  TransitionVisual.display();
  Theme.amp(themeVolume);
}



//States
void setState (int newState) {
  //Only change state if it's different from the current state
  if (newState == state) {
    return;
  }
  //Set the new state
  println("Setting new State="+newState);
  state = newState;
  switch(newState) {
  case START:
    //boolean Reset
    startGame = false;
    quitGame = false;
    gameIntroAnimation = false;
    gameStateStart = false;
    gameStateEnd = false;
    lvlUpfinish = false;
    restart = false;
    restartFinish = false;
    gameOver = false;
    startKey = false;
    //Game Setup
    DotStart = new Dot();
    GameButtonsStart = new GameButtons(dotWidth/2);
    TransitionVisual = new TransitionVisual();
    playTime = 0;
    numberOfParts = 1;
    //Sound
    Theme = new SoundFile(this, "assets/sounds/theme_bounce1.mp3");
    Click = new SoundFile(this, "assets/sounds/click_bounce1.mp3");
    Smash = new SoundFile(this, "assets/sounds/smash_bounce1.mp3");
    Atmo = new SoundFile(this, "assets/sounds/atmo_bounce.mp3");
    playClickSound = 0;
    themeVolume = 0;
    Theme.amp(themeVolume);
    Atmo.loop();
    break;
  case GAMEPLAY:
    //boolean Reset
    startGame = false;
    quitGame = false;
    gameIntroAnimation = false;
    gameStateStart = false;
    gameStateEnd = false;
    lvlUpfinish = false;
    restart = false;
    restartFinish = false;
    gameOver = false;
    startKey = false;
    //variabeln Reset
    currStepsDist = dotWidth+spacing;
    GameBtnPos = dotWidth+spacing;
    GameBtnWdt = GameWidth/numberOfParts;
    GameButtonSpeed = 0;
    MachPartPos = dotWidth+spacing;
    MachPartWdt = GameWidth/numberOfParts;
    MachPartPos = dotWidth+spacing;
    gameState = 0;
    Atmo.stop();
    themeVolume = 1;
    //Game Setup
    DotGame = new Dot();
    Border = new Border();
    MachPart = new MachPart[numberOfParts];
    GameButtons = new GameButtons[numberOfParts];
    RecycleVisual = new RecycleVisual();
    MenuButtonQuit = new MenuButton();
    MenuButtonRestart = new MenuButton();
    TransitionVisual = new TransitionVisual();
    InGameUI = new InGameUI();
    Timer = new Timer();
    //Maschiene Teile zuweisen
    for (int i=0; i < MachPart.length; i++) {
      MachPart[i] = new MachPart(MachPartPos, MachPartPos+MachPartWdt/2, MachPartWdt);
      MachPartPos += MachPartWdt;
    }
    //GameButtons zuweisen
    for (int i=0; i < GameButtons.length; i++) {
      GameButtons[i] = new GameButtons(GameBtnPos+MachPartWdt/2);
      GameBtnPos += GameBtnWdt;
    }
    //Sound
    playClickSound = 0;
    break;
  case LEVELUP:
    //EMPTY
    break;
  case RESTART:
    //EMPTY
    break;
  case GAMEOVER:
    //boolean Reset
    startGame = false;
    quitGame = false;
    gameIntroAnimation = false;
    gameStateStart = false;
    gameStateEnd = false;
    lvlUpfinish = false;
    restart = false;
    restartFinish = false;
    gameOver = false;
    startKey = false;
    //Game Setup
    MenuButtonQuit = new MenuButton();
    MenuButtonRestart = new MenuButton();
    TransitionVisual = new TransitionVisual();
    themeVolume = 0.05;
    Atmo.loop();
    break;
  }
}
