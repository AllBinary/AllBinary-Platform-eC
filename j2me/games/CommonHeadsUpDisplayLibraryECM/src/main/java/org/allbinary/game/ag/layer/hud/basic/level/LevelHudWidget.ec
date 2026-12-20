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
// package org.allbinary.game.ag.layer.hud.basic.level
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicHud"
import "PaintableInterface"
import "NullUtil"
import "PrimitiveLongUtil"
import "BasicColorFactory"
import "LEVEL"
import "Font"
import "Graphics"

public class LevelHudWidget : BasicHud
{
public:
   int level;
   int maxlevel;
   uint16 * levelString;
   uint16 * levelNumberCharArray;
   int levelNumberTotalDigits;
   int offset;
   PrimitiveLongUtil primitiveLongUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaintableInterface") || BasicHud::jimplements(jname);
   }

   void jfields_LevelHudWidget()
   {
      NullUtil jtemp1;
    jtemp1 = NullUtil_getInstance();
    this.levelNumberCharArray = jtemp1.NULL_CHAR_ARRAY;
   }
   LevelHudWidget jinit_LevelHudWidget_3(int maxlevel, int location, int direction)
   {
      BasicColorFactory jtemp2;
      {
        JString LEVEL;
        jtemp2 = BasicColorFactory_getInstance();
        jinit_BasicHud_4(location, direction, 2, jtemp2.GREY);
        jfields_LevelHudWidget();
        this.primitiveLongUtil = PrimitiveLongUtil_createPowerOfTen(1000);
        LEVEL = JR_lit("Lv ");
        this.levelString = (void *)(LEVEL.toCharArray());
        this.maxlevel = maxlevel;
        this.level = maxlevel;
        this.update();
        this.updateMaxHeight = 14;
      }
      return this;
   }
   virtual void updateMeasurement(Graphics graphics)
   {
        Font font;
        font = graphics.getFont_0();
        this.updateMaxWidth = font.getSize_0() * 4;
        this.offset = font.charsWidth_3_charAintint((void *)(this.levelString), 0, JR_len(this.levelString)) + font.getSize_0();
        BasicHud::updateMeasurement(graphics);
   }
   void update()
   {
        this.levelNumberCharArray = (void *)(this.primitiveLongUtil.getCharArray(this.level));
        this.levelNumberTotalDigits = this.primitiveLongUtil.getCurrentTotalDigits();
   }
   virtual void setLevel(int level)
   {
        this.level = level;
        this.update();
   }
   virtual void nextLevel()
   {
        this.level++;
        this.update();
   }
   virtual void previousLevel()
   {
        this.level--;
        if (this.level < 0) {
            this.level = 0;
        }
        this.update();
   }
   virtual bool isComplete()
   {
        if (this.level <= this.maxlevel) {
            return false;
        } else {
            return true;
        }
   }
   virtual void paint(Graphics graphics)
   {
        BasicHud::paintDX(graphics, (void *)(this.levelString), 0, JR_len(this.levelString), (void *)(this.levelNumberCharArray), 0, this.levelNumberTotalDigits, this.offset);
   }
   virtual void paintThreed(Graphics graphics)
   {
   }
};


void LevelHudWidget_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

LevelHudWidget LevelHudWidget_createHud(int maxlevel, int location, int direction)
{
        return (LevelHudWidget { }).jinit_LevelHudWidget_3(maxlevel, location, direction);
}


