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
// package org.allbinary.game.score
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PlayerGameInput"
import "HighScoresCanvas"
import "BasicArrayListD"
import "GameKeyEvent"
import "Graphics"

public class HighScoresCanvasInputProcessor : PlayerGameInput
{
public:
   HighScoresCanvas highScoresCanvas;
   HighScoresCanvasInputProcessor jinit_HighScoresCanvasInputProcessor_1(HighScoresCanvas highScoresCanvas)
   {
      {
        jinit_PlayerGameInput_3((BasicArrayListD { }).jinit_BasicArrayListD_0(), (BasicArrayListD { }).jinit_BasicArrayListD_0(), -1);
        this.highScoresCanvas = highScoresCanvas;
      }
      return this;
   }
   virtual void open()
   {
   }
   virtual void close()
   {
   }
   virtual void onPressGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
        PlayerGameInput::onPressGameKeyEvent(gameKeyEvent);
        this.update();
   }
   virtual void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
        PlayerGameInput::onDownGameKeyEvent(gameKeyEvent);
        this.update();
   }
   virtual void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
        PlayerGameInput::onUpGameKeyEvent(gameKeyEvent);
        this.update();
   }
   virtual void paint(Graphics graphics)
   {
   }
   virtual HighScoresCanvas getHighScoresCanvas()
   {
        return this.highScoresCanvas;
   }
};


void HighScoresCanvasInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


