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
import "HighScoresCanvasInputProcessor"
import "UpdateMyFontInterface"
import "DisplayInfoSingleton"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Anchor"
import "HighScoresCanvas"
import "Font"
import "Graphics"
import "GameKeyEventHandler"
import "BasicArrayList"
import "GameKeyEventUtil"
import "Canvas"

public class HighScoresCanvasLevelChangeInputProcessor : HighScoresCanvasInputProcessor
{
public:
   DisplayInfoSingleton displayInfoSingleton;
   JString INSTRUCTIONS;
   MyFontProcessor myFontProcessor;
   int anchor;
   int fontHeight;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || HighScoresCanvasInputProcessor::jimplements(jname);
   }

   void jfields_HighScoresCanvasLevelChangeInputProcessor()
   {
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    this.INSTRUCTIONS = JR_lit("(Right = Next Track, Left = Previous Track)");
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
    this.fontHeight = 0;
   }
   HighScoresCanvasLevelChangeInputProcessor jinit_HighScoresCanvasLevelChangeInputProcessor_1(HighScoresCanvas highScoresCanvas)
   {
      {
        jinit_HighScoresCanvasInputProcessor_1(highScoresCanvas);
        jfields_HighScoresCanvasLevelChangeInputProcessor();
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void open()
   {
      GameKeyEventHandler jtemp1;
        jtemp1 = GameKeyEventHandler_getInstance();
        jtemp1.addListener(this);
   }
   virtual void close()
   {
      GameKeyEventHandler jtemp2;
        jtemp2 = GameKeyEventHandler_getInstance();
        jtemp2.removeListener(this);
   }
   virtual void update()
   {
        BasicArrayList list;
        int size;
        list = this.getGameKeyEventList();
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            JObject anyType;
            int key;
            anyType = list.objectArray[index];
            key = GameKeyEventUtil_getKey(anyType);
            if (key == (Canvas_jclinit(), Canvas_RIGHT)) {
                
                
                this.getHighScoresCanvas().getGameInfo().nextGameLevel();
            } else if (key == (Canvas_jclinit(), Canvas_LEFT)) {
                
                
                this.getHighScoresCanvas().getGameInfo().previousGameLevel();
            }
            
            this.getHighScoresCanvas().executeUpdate();
        } }
        list.clear();
   }
   virtual void paint(Graphics graphics)
   {
        int width;
        int topScoresWidth;
        this.myFontProcessor.process(graphics);
        width = this.displayInfoSingleton.getLastWidth();
        
        topScoresWidth = (graphics.getFont().stringWidth(this.INSTRUCTIONS) >> 1);
        graphics.drawString(this.INSTRUCTIONS, (width >> 1) - topScoresWidth, this.fontHeight * 2, this.anchor);
   }
};


void HighScoresCanvasLevelChangeInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


