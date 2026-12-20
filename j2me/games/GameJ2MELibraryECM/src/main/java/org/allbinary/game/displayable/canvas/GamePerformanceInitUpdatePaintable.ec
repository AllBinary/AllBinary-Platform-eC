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
import "InitUpdatePaintable"
import "UpdateMyFontInterface"
import "DisplayInfoSingleton"
import "UpdateMyFontProcessor"
import "MyFontProcessor"
import "Font"
import "Graphics"
import "GameStatisticsFactory"
import "BasicColorFactory"

public class GamePerformanceInitUpdatePaintable : InitUpdatePaintable
{
public:
   int halfHeight;
   int * yArray;
   MyFontProcessor myFontProcessor;
   uint16 * * baseRefreshHelperCharArray;
   int defaultStringWidth;
   int RED;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "UpdateMyFontInterface") || InitUpdatePaintable::jimplements(jname);
   }

   void jfields_GamePerformanceInitUpdatePaintable()
   {
      DisplayInfoSingleton jtemp1;
      BasicColorFactory jtemp3;
    jtemp1 = DisplayInfoSingleton_getInstance();
    this.halfHeight = jtemp1.getLastHalfHeight();
    this.yArray = ((int *) JR_arrayOfInt(sizeof(int), 8, this.halfHeight + 30, this.halfHeight + 30, this.halfHeight + 30 + 15, this.halfHeight + 30 + 15, this.halfHeight + 30 + 30, this.halfHeight + 30 + 30, this.halfHeight + 30 + 45, this.halfHeight + 30 + 45));
    this.myFontProcessor = (UpdateMyFontProcessor { }).jinit_UpdateMyFontProcessor_1(this);
    this.baseRefreshHelperCharArray = ((uint16 * *) JR_newArray2(sizeof(uint16), 2, 0, 0));
    jtemp3 = BasicColorFactory_getInstance();
    this.RED = jtemp3.RED.intValue();
   }

   GamePerformanceInitUpdatePaintable jinit_GamePerformanceInitUpdatePaintable_0()
   {
      jinit_InitUpdatePaintable_0();
      jfields_GamePerformanceInitUpdatePaintable();
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.defaultStringWidth = MyFontProcessor_defaultStringWidth(font, 2);
        this.myFontProcessor = MyFontProcessor_getInstance();
   }
   virtual void init()
   {
   }
   virtual void update()
   {
      GameStatisticsFactory jtemp2;
        jtemp2 = GameStatisticsFactory_getInstance();
        this.baseRefreshHelperCharArray = (void *)(jtemp2.to2DCharArray());
   }
   virtual void paint(Graphics graphics)
   {
        uint16 * charArray;
        uint16 * charArray2;
        int size2;
        int size3;
        int size;
        this.myFontProcessor.process(graphics);
        graphics.setColor_1_int(this.RED);
        charArray = null;
        charArray2 = null;
        size2 = 0;
        size3 = 0;
        size = JR_len(this.baseRefreshHelperCharArray) - 2;
        { int index; for (index = size; index >= 0; index -= 2) {
            charArray = this.baseRefreshHelperCharArray[JR_index((void *)(this.baseRefreshHelperCharArray), index)];
            charArray2 = this.baseRefreshHelperCharArray[JR_index((void *)(this.baseRefreshHelperCharArray), index + 1)];
            size2 = JR_len(charArray);
            size3 = JR_len(charArray2);
            graphics.drawChars_6_charAintintintintint((void *)(charArray), 0, size2, 0, this.yArray[JR_index((void *)(this.yArray), index)], 0);
            graphics.drawChars_6_charAintintintintint((void *)(charArray2), 0, size3, size2 * this.defaultStringWidth, this.yArray[JR_index((void *)(this.yArray), index + 1)], 0);
        } }
   }
};


void GamePerformanceInitUpdatePaintable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


