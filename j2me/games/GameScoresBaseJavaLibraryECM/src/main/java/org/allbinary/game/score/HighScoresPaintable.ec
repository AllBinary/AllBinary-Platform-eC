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
import "Paintable"
import "ColorChangeListener"
import "UpdateMyFontInterface"
import "DisplayInfoSingleton"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "BasicColorFactory"
import "BasicColor"
import "NullHighScoresSingletonFactory"
import "HighScores"
import "Anchor"
import "Font"
import "Graphics"
import "ColorChangeEvent"
import "AllBinaryEventObject"
import "BasicArrayList"
import "HighScore"

public class HighScoresPaintable : Paintable
{
public:
   DisplayInfoSingleton displayInfoSingleton;
   MyFontProcessor myFontProcessor;
   BasicColor basicColor;
   HighScores highScores;
   int anchor;
   int charHeight;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ColorChangeListener") || !strcmp(jname, "UpdateMyFontInterface") || !strcmp(jname, "EventListenerInterface") || Paintable::jimplements(jname);
   }

   void jfields_HighScoresPaintable()
   {
      BasicColorFactory jtemp1;
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.WHITE;
    this.highScores = NullHighScoresSingletonFactory_getInstance();
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   HighScoresPaintable jinit_HighScoresPaintable_0()
   {
      jinit_Paintable_0();
      jfields_HighScoresPaintable();
      {
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.charHeight = font.getHeight_0();
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
        ColorChangeEvent colorChangeEvent;
        colorChangeEvent = ((ColorChangeEvent)(eventObject));
        this.basicColor = colorChangeEvent.getBasicColorP();
   }
   virtual void paint(Graphics graphics)
   {
      BasicColor jtemp2;
      Font jtemp3;
      Font jtemp4;
      Font jtemp5;
        int width;
        int height;
        JString heading;
        int topScoresWidth;
        int charHeight;
        JString columnTwoHeading;
        int columnTwoHeadingWidth;
        int index;
        int largestSecondColumnWidth;
        BasicArrayList list;
        int size;
        int vectorIndex;
        HighScore highScore;
        this.myFontProcessor.process(graphics);
        width = this.displayInfoSingleton.getLastWidth();
        height = this.displayInfoSingleton.getLastHeight();
        jtemp2 = this.getBasicColorP();
        graphics.setColor_1_int(jtemp2.intValue());
        heading = this.highScores.getHeading();
        jtemp3 = graphics.getFont_0();
        topScoresWidth = (jtemp3.stringWidth_1_String(heading) >> 1);
        charHeight = this.charHeight;
        graphics.drawString_4_Stringintintint(heading, (width >> 1) - topScoresWidth, charHeight, this.anchor);
        graphics.drawString_4_Stringintintint(this.highScores.getColumnOneHeading(), 10, charHeight * 3, this.anchor);
        columnTwoHeading = this.highScores.getColumnTwoHeading();
        jtemp4 = graphics.getFont_0();
        columnTwoHeadingWidth = jtemp4.stringWidth_1_String(columnTwoHeading);
        graphics.drawString_4_Stringintintint(columnTwoHeading, width - 10 - columnTwoHeadingWidth, charHeight * 3, this.anchor);
        index = 4;
        largestSecondColumnWidth = columnTwoHeadingWidth;
        list = this.highScores.getList();
        size = list.size();
        vectorIndex = 0;
        highScore = null;
        while (vectorIndex < size && charHeight * index < height - (charHeight * 2)) {
            int nextScoreWidth;
            highScore = ((HighScore)(list.objectArray[JR_index((void *)(list.objectArray), vectorIndex)]));
            jtemp5 = graphics.getFont_0();
            nextScoreWidth = jtemp5.stringWidth_1_String(highScore.getScoreString());
            if (nextScoreWidth > largestSecondColumnWidth) {
                largestSecondColumnWidth = nextScoreWidth;
            }
            vectorIndex++;
        }
        vectorIndex = 0;
        while (vectorIndex < size && charHeight * index < height - (charHeight * 2)) {
            highScore = ((HighScore)(list.objectArray[JR_index((void *)(list.objectArray), vectorIndex)]));
            graphics.drawString_4_Stringintintint(highScore.getName(), 10, charHeight * index, this.anchor);
            graphics.drawString_4_Stringintintint(highScore.getScoreString(), width - 10 - largestSecondColumnWidth, charHeight * index, this.anchor);
            index++;
            vectorIndex++;
        }
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
   virtual void setHighScores(HighScores highScores)
   {
        this.highScores = highScores;
   }
};


void HighScoresPaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


