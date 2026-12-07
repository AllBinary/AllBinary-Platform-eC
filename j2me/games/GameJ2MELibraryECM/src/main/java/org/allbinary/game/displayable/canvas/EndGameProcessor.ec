/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Processor"
import "GameStateFactory"
import "AllBinaryGameCanvas"
import "NullPaintable"
import "HighScoresHelperBase"
import "HighScores"
import "NullHighScoresSingletonFactory"

public class EndGameProcessor : Processor
{
public:
   GameStateFactory gameStateFactory;
   AllBinaryGameCanvas gameCanvas;
   int64 WAIT;

   void jfields_EndGameProcessor()
   {
    this.gameStateFactory = GameStateFactory_getInstance();
    this.WAIT = 5000LL;
   }
   EndGameProcessor jinit_EndGameProcessor_1(AllBinaryGameCanvas gameCanvas)
   {
      jinit_Processor_0();
      jfields_EndGameProcessor();
      {
        this.gameCanvas = gameCanvas;
      }
      return this;
   }
   virtual void process()
   {
      TimeDelayHelper jtemp1;
      HighScoresPaintable jtemp2;
        if (this.gameCanvas.isHighScoreSubmitted()) {
            jtemp1 = this.gameCanvas.getGameStateTimeHelper();
            if (jtemp1.isElapsedTNT(this.WAIT)) {
                if (this.gameCanvas.getGameState() == this.gameStateFactory.SHOW_END_RESULT_GAME_STATE) {
                    HighScoresHelperBase highScoresBase;
                    HighScores highScores;
                    highScoresBase = ((HighScoresHelperBase)(this.gameCanvas.highScoresHelper));
                    highScores = highScoresBase.getSelectedHighScores();
                    if (highScores != NullHighScoresSingletonFactory_getInstance()) {
                        highScoresBase.selectHighScores();
                        jtemp2 = this.gameCanvas.getRealHighScoresPaintable();
                        jtemp2.setHighScores(highScores);
                        this.gameCanvas.setGameState(this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE);
                        this.gameCanvas.setHighScoresPaintable(this.gameCanvas.getRealHighScoresPaintable());
                    }
                } else if (this.gameCanvas.getGameState() == this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE) {
                    this.gameCanvas.setGameState(this.gameStateFactory.SHOW_END_RESULT_GAME_STATE);
                    this.gameCanvas.setHighScoresPaintable(NullPaintable_getInstance());
                }
            }
        }
   }
};


void EndGameProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


